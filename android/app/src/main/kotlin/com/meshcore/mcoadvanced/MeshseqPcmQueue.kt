package com.meshcore.mcoadvanced

import java.util.ArrayDeque
import java.util.concurrent.LinkedBlockingQueue
import java.util.concurrent.ThreadPoolExecutor
import java.util.concurrent.TimeUnit

internal interface MeshseqPcmSink {
    fun write(pcm: ByteArray, offset: Int, size: Int): Int
    fun pause()
    fun play()
    fun close()
}

/** Maps the hardware clock to real PCM, excluding any final startup padding. */
internal class MeshseqPcmTimeline {
    private val padding = ArrayDeque<Pair<Long, Long>>()
    private var physicalFrames = 0L
    private var removedPadding = 0L
    private var lastHead = 0L
    private var wraps = 0L
    var writtenFrames = 0L
        private set

    fun append(frames: Int, pad: Int) {
        require(frames >= 0 && pad >= 0)
        physicalFrames += frames
        writtenFrames += frames
        if (pad > 0) {
            padding.addLast(Pair(physicalFrames, physicalFrames + pad))
            physicalFrames += pad
        }
    }

    fun position(unsignedHead: Long): Long {
        if (unsignedHead < lastHead) {
            check(lastHead - unsignedHead > (1L shl 31)) { "AudioTrack playback clock reset" }
            wraps += 1L shl 32
        }
        lastHead = unsignedHead
        val physical = wraps + unsignedHead
        while (padding.isNotEmpty() && padding.first.second <= physical) {
            val range = padding.removeFirst()
            removedPadding += range.second - range.first
        }
        val pending = padding.peekFirst()
        val partialPadding = if (pending == null) 0L else maxOf(0L, physical - pending.first)
        return (physical - removedPadding - partialPadding).coerceIn(0L, writtenFrames)
    }
}

/** One blocking writer, a bounded queue and no work while explicitly paused. */
internal class MeshseqPcmQueue(private val sink: MeshseqPcmSink, private val minimumFrames: Int) {
    private val monitor = Object()
    private val executor = ThreadPoolExecutor(1, 1, 0L, TimeUnit.MILLISECONDS,
        LinkedBlockingQueue<Runnable>(3), { task -> Thread(task, "meshseq-pcm").apply { isDaemon = true } })
    private val timeline = MeshseqPcmTimeline()
    @Volatile private var closed = false
    @Volatile private var paused = false
    @Volatile private var revision = 0L
    @Volatile var failure: Exception? = null
        private set
    @Volatile var submittedFrames = 0L
        private set
    val writtenFrames: Long get() = timeline.writtenFrames

    init { require(minimumFrames > 0) }

    fun enqueue(pcm: ByteArray) {
        check(!closed)
        failure?.let { throw it }
        require(pcm.isNotEmpty() && pcm.size <= 64000 && pcm.size % 2 == 0)
        val frames = pcm.size / 2
        val pad = maxOf(0, minimumFrames - frames)
        // A short final block must also reach AudioTrack's startup threshold.
        val bytes = if (pad == 0) pcm else pcm.copyOf(pcm.size + pad * 2)
        executor.execute {
            try {
                var offset = 0
                while (offset < bytes.size && !closed && failure == null) {
                    synchronized(monitor) { while (paused && !closed) monitor.wait() }
                    if (closed) break
                    val before = revision
                    val count = sink.write(bytes, offset, bytes.size - offset)
                    if (closed) break
                    if (count <= 0 && (paused || before != revision)) continue
                    check(count > 0 && count <= bytes.size - offset && count % 2 == 0) {
                        "AudioTrack write returned $count"
                    }
                    offset += count
                    submittedFrames += count / 2
                }
            } catch (error: Exception) {
                if (!closed) failure = error
            }
        }
        timeline.append(frames, pad)
    }

    fun position(unsignedHead: Long): Long = timeline.position(unsignedHead)

    fun pause() {
        paused = true
        revision++
        sink.pause()
    }

    fun resume() {
        sink.play()
        synchronized(monitor) { paused = false; revision++; monitor.notifyAll() }
    }

    fun close() {
        synchronized(monitor) {
            if (closed) return
            closed = true
            monitor.notifyAll()
        }
        try { sink.close() } finally { executor.shutdownNow() }
    }
}

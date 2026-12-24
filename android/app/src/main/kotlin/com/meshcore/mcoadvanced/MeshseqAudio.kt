package com.meshcore.mcoadvanced

import android.media.AudioAttributes
import android.media.AudioFormat
import android.media.AudioTrack
import android.content.Context
import android.util.Log
import android.os.Build
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.plugin.common.MethodChannel

/** Small bounded PCM sink; synthesis runs in the Dart worker, not on this thread. */
class MeshseqAudio : FlutterPlugin {
    private var channel: MethodChannel? = null
    private var track: AudioTrack? = null
    private var id = -1L
    private var queue: MeshseqPcmQueue? = null
    private var context: Context? = null
    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        context = binding.applicationContext
        channel = MethodChannel(binding.binaryMessenger, "mco_advanced/meshseq_audio").also {
            it.setMethodCallHandler { call, result ->
                try {
                    val requested = call.argument<Number>("id")?.toLong() ?: -2L
                    if (requested == id && (call.method == "write" || call.method == "position")) {
                        MeshseqPlaybackService.lastError?.let { throw it }
                        queue?.failure?.let { throw it }
                    }
                    when (call.method) {
                        "open" -> {
                            close()
                            val rate = call.argument<Number>("rate")?.toInt() ?: 0
                            require(rate == 32000)
                            val minimum = AudioTrack.getMinBufferSize(rate, AudioFormat.CHANNEL_OUT_MONO, AudioFormat.ENCODING_PCM_16BIT)
                            require(minimum > 0)
                            track = AudioTrack.Builder()
                                .setAudioAttributes(AudioAttributes.Builder().setUsage(AudioAttributes.USAGE_MEDIA).setContentType(AudioAttributes.CONTENT_TYPE_MUSIC).build())
                                .setAudioFormat(AudioFormat.Builder().setSampleRate(rate).setChannelMask(AudioFormat.CHANNEL_OUT_MONO).setEncoding(AudioFormat.ENCODING_PCM_16BIT).build())
                                .setBufferSizeInBytes(maxOf(minimum, rate * 6))
                                .setTransferMode(AudioTrack.MODE_STREAM).build()
                            check(track!!.state == AudioTrack.STATE_INITIALIZED)
                            val current = track!!
                            val bufferFrames = current.setBufferSizeInFrames(maxOf(minimum / 2, rate / 4))
                            check(bufferFrames > 0) { "AudioTrack buffer setup failed: $bufferFrames" }
                            queue = MeshseqPcmQueue(object : MeshseqPcmSink {
                                override fun write(pcm: ByteArray, offset: Int, size: Int): Int =
                                    current.write(pcm, offset, size, AudioTrack.WRITE_BLOCKING)
                                override fun pause() { current.pause() }
                                override fun play() { current.play() }
                                override fun close() {
                                    try { current.pause(); current.flush() } finally { current.release() }
                                }
                            }, bufferFrames)
                            id = requested
                            context?.let { MeshseqPlaybackService.start(it) }
                            track!!.play()
                            result.success(null)
                        }
                        "write" -> {
                            if (requested == id) {
                                val pcm = call.argument<ByteArray>("pcm") ?: error("PCM required")
                                require(pcm.size <= 64000 && pcm.size % 2 == 0)
                                queue?.enqueue(pcm) ?: error("Audio queue unavailable")
                            }
                            result.success(null)
                        }
                        "position" -> result.success(if (requested == id) queue?.position(track?.playbackHeadPosition?.toLong()?.and(0xffffffffL) ?: 0L) ?: 0L else 0L)
                        "diagnostics" -> result.success(if (requested != id) null else mapOf(
                            "androidSdk" to Build.VERSION.SDK_INT,
                            "audioState" to track?.state,
                            "playState" to track?.playState,
                            "writtenFrames" to queue?.writtenFrames,
                            "submittedFrames" to queue?.submittedFrames,
                            "headFrames" to track?.playbackHeadPosition?.toLong()?.and(0xffffffffL),
                            "bufferFrames" to track?.bufferSizeInFrames,
                            "capacityFrames" to if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.N) track?.bufferCapacityInFrames else null,
                            "underruns" to if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.N) track?.underrunCount else null,
                        ))
                        "pause" -> { if (requested == id) { queue?.pause(); context?.let { MeshseqPlaybackService.stop(it) } }; result.success(null) }
                        "resume" -> { if (requested == id) { context?.let { MeshseqPlaybackService.start(it) }; queue?.resume() }; result.success(null) }
                        "close" -> { if (requested == id) close(); result.success(null) }
                        else -> result.notImplemented()
                    }
                } catch (error: Exception) {
                    val details = mapOf(
                        "method" to call.method,
                        "origin" to when (error) {
                            MeshseqPlaybackService.lastError -> "background-service"
                            queue?.failure -> "pcm-writer"
                            else -> "audio-output"
                        },
                        "exception" to error.javaClass.simpleName,
                        "androidSdk" to Build.VERSION.SDK_INT,
                        "nativeMessage" to error.message,
                        "nativeStack" to Log.getStackTraceString(error),
                    )
                    try { close() } catch (_: Exception) { /* Preserve the original output error. */ }
                    result.error("meshseq_audio", "Audio output unavailable", details)
                }
            }
        }
    }
    private fun close() {
        val current = track
        val writer = queue
        track = null; queue = null; id = -1
        try {
            if (writer != null) {
                writer.close()
            } else if (current != null) {
                try { current.pause(); current.flush() } catch (_: Exception) { }
                try { current.release() } catch (_: Exception) { }
            }
        } finally {
            context?.let { MeshseqPlaybackService.stop(it) }
        }
    }
    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        channel?.setMethodCallHandler(null); channel = null; close()
        context = null
    }
}

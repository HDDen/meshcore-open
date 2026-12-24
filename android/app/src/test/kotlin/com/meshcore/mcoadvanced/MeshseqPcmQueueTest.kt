package com.meshcore.mcoadvanced

import java.io.ByteArrayOutputStream
import java.util.concurrent.CountDownLatch
import java.util.concurrent.RejectedExecutionException
import java.util.concurrent.TimeUnit
import org.junit.Assert.*
import org.junit.Test

class MeshseqPcmQueueTest {
    private class Sink(private val bytesExpected: Int, private val partialBytes: Int = 64000) : MeshseqPcmSink {
        val entered = CountDownLatch(1)
        val complete = CountDownLatch(1)
        val bytes = ByteArrayOutputStream()
        var gate: CountDownLatch? = null
        var fail = false
        @Volatile var closed = false
        override fun write(pcm: ByteArray, offset: Int, size: Int): Int {
            entered.countDown()
            gate?.await()
            if (closed) return 0
            if (fail) throw IllegalStateException("Synthetic PCM writer failure")
            val count = minOf(partialBytes, size)
            bytes.write(pcm, offset, count)
            if (bytes.size() >= bytesExpected) complete.countDown()
            return count
        }
        override fun pause() {}
        override fun play() {}
        override fun close() { closed = true; gate?.countDown() }
    }

    private fun await(latch: CountDownLatch) { assertTrue(latch.await(2, TimeUnit.SECONDS)) }

    @Test fun shortPcmReachesTheStartupThresholdWithoutExtendingItsPosition() {
        val sink = Sink(16000)
        val queue = MeshseqPcmQueue(sink, 8000)
        try {
            val pcm = ByteArray(3200) { 7 }
            queue.enqueue(pcm)
            await(sink.complete)
            assertArrayEquals(pcm, sink.bytes.toByteArray().copyOf(pcm.size))
            assertTrue(sink.bytes.toByteArray().drop(pcm.size).all { it == 0.toByte() })
            assertEquals(1600L, queue.writtenFrames)
            assertEquals(1600L, queue.position(8000))
        } finally { queue.close() }
    }

    @Test fun partialWritesPreserveEveryByteAndTheirOrder() {
        val pcm = ByteArray(64000) { (it % 127).toByte() }
        val sink = Sink(pcm.size, 126)
        val queue = MeshseqPcmQueue(sink, 8000)
        try {
            queue.enqueue(pcm)
            await(sink.complete)
            assertArrayEquals(pcm, sink.bytes.toByteArray())
            assertEquals(32000L, queue.position(32000))
            assertNull(queue.failure)
        } finally { queue.close() }
    }

    @Test fun pauseHoldsQueuedWritesAndResumeUsesTheSameQueue() {
        val sink = Sink(4)
        val queue = MeshseqPcmQueue(sink, 2)
        try {
            queue.pause()
            queue.enqueue(byteArrayOf(1, 2, 3, 4))
            assertFalse(sink.entered.await(100, TimeUnit.MILLISECONDS))
            queue.resume()
            await(sink.complete)
            assertArrayEquals(byteArrayOf(1, 2, 3, 4), sink.bytes.toByteArray())
        } finally { queue.close() }
    }

    @Test fun closeUnblocksAWriterAndDiscardsPendingAudio() {
        val sink = Sink(4)
        sink.gate = CountDownLatch(1)
        val queue = MeshseqPcmQueue(sink, 2)
        queue.enqueue(byteArrayOf(1, 2, 3, 4))
        await(sink.entered)
        queue.enqueue(byteArrayOf(5, 6, 7, 8))
        queue.close()
        queue.close()
        assertTrue(sink.closed)
        assertEquals(0, sink.bytes.size())
        assertNull(queue.failure)
    }

    @Test fun queueCapacityIsBoundedWhileTheSinkIsBlocked() {
        val sink = Sink(4)
        sink.gate = CountDownLatch(1)
        val queue = MeshseqPcmQueue(sink, 2)
        try {
            queue.enqueue(ByteArray(4))
            await(sink.entered)
            repeat(3) { queue.enqueue(ByteArray(4)) }
            try {
                queue.enqueue(ByteArray(4))
                fail("Unbounded audio queue")
            } catch (_: RejectedExecutionException) {}
            assertEquals(8L, queue.writtenFrames)
        } finally { queue.close() }
    }

    @Test fun writerFailureIsAvailableForTheNextPlatformCall() {
        val sink = Sink(4)
        sink.fail = true
        val queue = MeshseqPcmQueue(sink, 2)
        try {
            queue.enqueue(ByteArray(4))
            await(sink.entered)
            val deadline = System.nanoTime() + TimeUnit.SECONDS.toNanos(2)
            while (queue.failure == null && System.nanoTime() < deadline) Thread.sleep(5)
            assertTrue(queue.failure is IllegalStateException)
            try {
                queue.enqueue(ByteArray(4))
                fail("Failed writer accepted more audio")
            } catch (error: IllegalStateException) {
                assertEquals("Synthetic PCM writer failure", error.message)
            }
        } finally { queue.close() }
    }

    @Test fun clockRemovesOnlyPaddingAndContinuesIntoTheNextChunk() {
        val clock = MeshseqPcmTimeline()
        clock.append(10, 5)
        clock.append(20, 0)
        assertEquals(8L, clock.position(8))
        assertEquals(10L, clock.position(13))
        assertEquals(10L, clock.position(15))
        assertEquals(20L, clock.position(25))
        assertEquals(30L, clock.position(35))
    }

    @Test fun hardwareCounterWrapPreservesLongPlayback() {
        val clock = MeshseqPcmTimeline()
        clock.append(Int.MAX_VALUE, 0)
        clock.append(Int.MAX_VALUE, 0)
        clock.append(10, 0)
        assertEquals(4294967294L, clock.position(4294967294L))
        assertEquals(4294967300L, clock.position(4))
    }
}

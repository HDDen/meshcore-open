package com.meshcore.mcoadvanced

import android.media.AudioAttributes
import android.media.AudioFormat
import android.media.AudioTrack
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.plugin.common.MethodChannel

/** Small bounded PCM sink; synthesis runs in the Dart worker, not on this thread. */
class MeshseqAudio : FlutterPlugin {
    private var channel: MethodChannel? = null
    private var track: AudioTrack? = null
    private var id = -1L
    private var written = 0L
    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        channel = MethodChannel(binding.binaryMessenger, "mco_advanced/meshseq_audio").also {
            it.setMethodCallHandler { call, result ->
                try {
                    val requested = call.argument<Number>("id")?.toLong() ?: -2L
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
                            id = requested; written = 0
                            track!!.play()
                            result.success(null)
                        }
                        "write" -> {
                            if (requested == id) {
                                val pcm = call.argument<ByteArray>("pcm") ?: error("PCM required")
                                require(pcm.size <= 64000 && pcm.size % 2 == 0)
                                val count = track?.write(pcm, 0, pcm.size, AudioTrack.WRITE_NON_BLOCKING) ?: -1
                                check(count == pcm.size) { "Audio buffer unavailable" }
                                written += count / 2
                            }
                            result.success(null)
                        }
                        "position" -> result.success(if (requested == id) minOf(written, track?.playbackHeadPosition?.toLong()?.and(0xffffffffL) ?: 0L) else 0L)
                        "pause" -> { if (requested == id) track?.pause(); result.success(null) }
                        "resume" -> { if (requested == id) track?.play(); result.success(null) }
                        "close" -> { if (requested == id) close(); result.success(null) }
                        else -> result.notImplemented()
                    }
                } catch (_: Exception) {
                    close()
                    result.error("meshseq_audio", "Audio output unavailable", null)
                }
            }
        }
    }
    private fun close() {
        val current = track
        track = null; id = -1; written = 0
        if (current != null) {
            try { current.pause(); current.flush() } catch (_: Exception) { }
            try { current.release() } catch (_: Exception) { }
        }
    }
    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        channel?.setMethodCallHandler(null); channel = null; close()
    }
}

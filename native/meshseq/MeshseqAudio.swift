import AVFoundation
#if os(iOS)
import Flutter
#else
import FlutterMacOS
#endif

final class MeshseqAudio {
  private var engine: AVAudioEngine?
  private var player: AVAudioPlayerNode?
  private var format: AVAudioFormat?
  private var id: Int64 = -1
  private var written: Int64 = 0
  private var lastPosition: Int64 = 0
  private var pausedPosition: Int64?

  static func register(messenger: FlutterBinaryMessenger) {
    let sink = MeshseqAudio()
    let channel = FlutterMethodChannel(name: "mco_advanced/meshseq_audio", binaryMessenger: messenger)
    channel.setMethodCallHandler { call, result in sink.handle(call, result) }
  }
  private func close() {
    player?.stop(); engine?.stop()
    player = nil; engine = nil; format = nil; id = -1; written = 0
    lastPosition = 0; pausedPosition = nil
    // The application also owns background audio: do not deactivate or
    // reconfigure its shared AVAudioSession when this individual player stops.
  }
  private func framePosition() -> Int64? {
    guard let p = player, let t = p.lastRenderTime,
          let playback = p.playerTime(forNodeTime: t) else { return nil }
    return min(written, max(0, playback.sampleTime))
  }
  private func handle(_ call: FlutterMethodCall, _ result: @escaping FlutterResult) {
    let args = call.arguments as? [String: Any] ?? [:]
    let requested = (args["id"] as? NSNumber)?.int64Value ?? -2
    do {
      switch call.method {
      case "open":
        close()
        guard (args["rate"] as? NSNumber)?.intValue == 32000,
              let f = AVAudioFormat(standardFormatWithSampleRate: 32000, channels: 1) else {
          throw NSError(domain: "meshseq", code: 1)
        }
        let e = AVAudioEngine(), p = AVAudioPlayerNode()
        e.attach(p); e.connect(p, to: e.mainMixerNode, format: f)
        try e.start()
        engine = e; player = p; format = f; id = requested
        result(nil)
      case "write":
        guard requested == id else { result(nil); return }
        guard let pcm = args["pcm"] as? FlutterStandardTypedData, pcm.data.count <= 64000,
              pcm.data.count % 2 == 0, let f = format, let p = player,
              let buffer = AVAudioPCMBuffer(pcmFormat: f, frameCapacity: AVAudioFrameCount(pcm.data.count / 2)),
              let output = buffer.floatChannelData?[0] else { throw NSError(domain: "meshseq", code: 2) }
        buffer.frameLength = buffer.frameCapacity
        pcm.data.withUnsafeBytes { (bytes: UnsafeRawBufferPointer) in
          for i in 0..<Int(buffer.frameLength) {
            let value = UInt16(bytes[i * 2]) | (UInt16(bytes[i * 2 + 1]) << 8)
            output[i] = Float(Int16(bitPattern: value)) / 32768
          }
        }
        p.scheduleBuffer(buffer, at: nil, options: [])
        written += Int64(buffer.frameLength)
        if !p.isPlaying && pausedPosition == nil { p.play() }
        result(nil)
      case "position":
        guard requested == id else { result(0); return }
        lastPosition = pausedPosition ?? framePosition() ?? lastPosition
        result(lastPosition)
      case "pause":
        if requested == id {
          lastPosition = framePosition() ?? lastPosition
          player?.pause()
          pausedPosition = framePosition() ?? lastPosition
        }
        result(nil)
      case "resume":
        if requested == id {
          pausedPosition = nil
          if written > 0 { player?.play() }
        }
        result(nil)
      case "close":
        if requested == id { close() }
        result(nil)
      default: result(FlutterMethodNotImplemented)
      }
    } catch {
      close()
      result(FlutterError(code: "meshseq_audio", message: "Audio output unavailable", details: nil))
    }
  }
}

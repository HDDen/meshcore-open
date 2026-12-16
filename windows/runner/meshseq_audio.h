#ifndef RUNNER_MESHSEQ_AUDIO_H_
#define RUNNER_MESHSEQ_AUDIO_H_
#include <flutter/binary_messenger.h>
#include <flutter/encodable_value.h>
#include <flutter/method_channel.h>
#include <windows.h>
#include <mmsystem.h>
#include <cstdint>
#include <memory>
#include <vector>

class MeshseqAudio {
 public:
  explicit MeshseqAudio(flutter::BinaryMessenger* messenger);
  ~MeshseqAudio();
 private:
  struct Buffer { WAVEHDR header{}; std::vector<uint8_t> bytes; };
  void Close();
  void Collect();
  HWAVEOUT device_ = nullptr;
  int64_t id_ = -1;
  uint64_t written_ = 0;
  std::vector<std::unique_ptr<Buffer>> buffers_;
  std::unique_ptr<flutter::MethodChannel<flutter::EncodableValue>> channel_;
};
#endif

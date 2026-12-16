#ifndef MESHSEQ_AUDIO_H_
#define MESHSEQ_AUDIO_H_

#include <flutter_linux/flutter_linux.h>
#include "meshseq_audio_output.h"

class MeshseqAudio {
 public:
  explicit MeshseqAudio(FlBinaryMessenger* messenger);
  ~MeshseqAudio();

 private:
  void Handle(FlMethodCall* call);
  FlMethodChannel* channel_ = nullptr;
  MeshseqAudioOutput output_;
  int64_t id_ = -1;
};

#endif

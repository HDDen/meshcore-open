#ifndef MESHSEQ_AUDIO_OUTPUT_H_
#define MESHSEQ_AUDIO_OUTPUT_H_

#include <glib.h>
#include <pulse/glib-mainloop.h>
#include <pulse/pulseaudio.h>

#include <cstddef>
#include <cstdint>
#include <functional>
#include <list>
#include <memory>

// All methods and callbacks run on GTK's main context. No audio resources
// exist before Open; Close cancels operations before releasing their owners.
class MeshseqAudioOutput {
 public:
  using Completion = std::function<void(bool)>;
  MeshseqAudioOutput() = default;
  MeshseqAudioOutput(const MeshseqAudioOutput&) = delete;
  MeshseqAudioOutput& operator=(const MeshseqAudioOutput&) = delete;
  ~MeshseqAudioOutput();
  void Open(Completion completion);
  bool Write(const uint8_t* pcm, size_t bytes);
  bool Position(int64_t* frames);
  void Pause(bool paused, Completion completion);
  void Close();

 private:
  struct Operation {
    MeshseqAudioOutput* owner;
    Completion completion;
    pa_operation* operation = nullptr;
    guint timeout = 0;
    bool paused;
  };
  void ContextReady();
  void StreamReady();
  void Finish(Operation* operation, bool success);
  void Fail();
  bool ReadPosition(int64_t* frames);
  bool Ready() const;
  pa_glib_mainloop* loop_ = nullptr;
  pa_context* context_ = nullptr;
  pa_stream* stream_ = nullptr;
  Completion opening_;
  guint open_timeout_ = 0;
  guint failure_source_ = 0;
  std::list<std::unique_ptr<Operation>> operations_;
  int64_t written_ = 0, position_ = 0;
  bool paused_ = false, started_ = false, failed_ = false;
};

#endif

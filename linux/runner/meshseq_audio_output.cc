#include "meshseq_audio_output.h"

#include <algorithm>
#include <utility>

namespace {
constexpr uint32_t kRate = 32000;
constexpr size_t kMaxBytes = kRate * 2;
constexpr uint32_t kBufferBytes = kRate * 2 * 3;
}

MeshseqAudioOutput::~MeshseqAudioOutput() { Close(); }

bool MeshseqAudioOutput::Ready() const {
  return !failed_ && stream_ && pa_stream_get_state(stream_) == PA_STREAM_READY;
}

void MeshseqAudioOutput::Open(Completion completion) {
  Close();
  opening_ = std::move(completion);
  loop_ = pa_glib_mainloop_new(nullptr);
  if (!loop_) { Fail(); return; }
  context_ = pa_context_new(pa_glib_mainloop_get_api(loop_), "MCO Advanced meshseq");
  if (!context_) { Fail(); return; }
  open_timeout_ = g_timeout_add_seconds(5, [](gpointer data) -> gboolean {
    auto* self = static_cast<MeshseqAudioOutput*>(data);
    self->open_timeout_ = 0;
    self->Fail();
    return G_SOURCE_REMOVE;
  }, this);
  pa_context_set_state_callback(context_, [](pa_context*, void* data) {
    static_cast<MeshseqAudioOutput*>(data)->ContextReady();
  }, this);
  // Connecting must not spawn a new sound server or wait on GTK's thread.
  if (pa_context_connect(context_, nullptr, PA_CONTEXT_NOAUTOSPAWN, nullptr) < 0) {
    Fail();
  }
}

void MeshseqAudioOutput::ContextReady() {
  if (failed_) { return; }
  const auto state = pa_context_get_state(context_);
  if (state == PA_CONTEXT_FAILED || state == PA_CONTEXT_TERMINATED) { Fail(); return; }
  if (state != PA_CONTEXT_READY || stream_) { return; }
  const pa_sample_spec spec{PA_SAMPLE_S16LE, kRate, 1};
  stream_ = pa_stream_new(context_, "meshseq", &spec, nullptr);
  if (!stream_) { Fail(); return; }
  pa_stream_set_state_callback(stream_, [](pa_stream*, void* data) {
    static_cast<MeshseqAudioOutput*>(data)->StreamReady();
  }, this);
  // A positive prebuf prevents the read index overtaking the write index on
  // underrun. One frame also allows a final short chunk to start immediately.
  const pa_buffer_attr attributes{kBufferBytes, kMaxBytes, 2, kMaxBytes,
                                 static_cast<uint32_t>(-1)};
  const auto flags = static_cast<pa_stream_flags_t>(PA_STREAM_START_CORKED |
      PA_STREAM_INTERPOLATE_TIMING | PA_STREAM_AUTO_TIMING_UPDATE);
  if (pa_stream_connect_playback(stream_, nullptr, &attributes, flags,
                                 nullptr, nullptr) < 0) { Fail(); }
}

void MeshseqAudioOutput::StreamReady() {
  if (failed_) { return; }
  const auto state = pa_stream_get_state(stream_);
  if (state == PA_STREAM_FAILED || state == PA_STREAM_TERMINATED) { Fail(); return; }
  if (state != PA_STREAM_READY || !opening_) { return; }
  if (open_timeout_) { g_source_remove(open_timeout_); open_timeout_ = 0; }
  auto completion = std::move(opening_);
  completion(true);
}

bool MeshseqAudioOutput::Write(const uint8_t* pcm, size_t bytes) {
  if (!Ready() || !pcm || bytes == 0 || bytes > kMaxBytes || bytes % 2) { return false; }
  int64_t played = 0;
  if (!Position(&played) || written_ - played + static_cast<int64_t>(bytes / 2) >
      kBufferBytes / 2) { return false; }
  // With no free callback PulseAudio copies the bytes before returning.
  if (pa_stream_write(stream_, pcm, bytes, nullptr, 0, PA_SEEK_RELATIVE) < 0) {
    Fail(); return false;
  }
  written_ += bytes / 2;
  if (!started_ && !paused_) {
    Pause(false, [](bool) {});
  }
  return Ready();
}

bool MeshseqAudioOutput::ReadPosition(int64_t* frames) {
  if (!Ready()) { return false; }
  pa_usec_t latency = 0;
  int negative = 0;
  if (pa_stream_get_latency(stream_, &latency, &negative) < 0) {
    if (pa_context_errno(context_) != PA_ERR_NODATA) { return false; }
    *frames = position_; return true;
  }
  // Use queued latency rather than elapsed wall time: an underrun must not
  // count silence as consumed PCM. Cork retains the server's queued samples.
  const int64_t queued = negative ? 0 :
      static_cast<int64_t>(latency / 1000000) * kRate +
      static_cast<int64_t>(latency % 1000000) * kRate / 1000000;
  position_ = std::max(position_, std::min(written_, std::max<int64_t>(0, written_ - queued)));
  *frames = position_;
  return true;
}

bool MeshseqAudioOutput::Position(int64_t* frames) {
  if (!Ready()) { return false; }
  if (paused_) { *frames = position_; return true; }
  return ReadPosition(frames);
}

void MeshseqAudioOutput::Pause(bool paused, Completion completion) {
  if (!Ready()) { completion(false); return; }
  paused_ = paused;
  if (!paused) { started_ = true; }
  auto operation = std::make_unique<Operation>();
  operation->owner = this;
  operation->completion = std::move(completion);
  operation->paused = paused;
  auto* pending = operation.get();
  operations_.push_back(std::move(operation));
  pending->timeout = g_timeout_add_seconds(5, [](gpointer data) -> gboolean {
    auto* op = static_cast<Operation*>(data);
    op->timeout = 0;
    op->owner->Fail();
    return G_SOURCE_REMOVE;
  }, pending);
  pending->operation = pa_stream_cork(stream_, paused ? 1 : 0,
    [](pa_stream*, int success, void* data) {
      auto* op = static_cast<Operation*>(data);
      op->owner->Finish(op, success != 0);
    }, pending);
  if (!pending->operation) { Fail(); }
}

void MeshseqAudioOutput::Finish(Operation* operation, bool success) {
  if (failed_) { return; }
  if (!success) { Fail(); return; }
  if (operation->paused && paused_) {
    int64_t ignored = 0;
    if (!ReadPosition(&ignored)) { Fail(); return; }
  }
  auto completion = std::move(operation->completion);
  if (operation->timeout) { g_source_remove(operation->timeout); }
  pa_operation_unref(operation->operation);
  operations_.remove_if([operation](const std::unique_ptr<Operation>& candidate) {
    return candidate.get() == operation;
  });
  completion(true);
}

void MeshseqAudioOutput::Fail() {
  failed_ = true;
  if (failure_source_) { return; }
  // Do not free PulseAudio's GLib event objects inside their own callbacks.
  failure_source_ = g_idle_add([](gpointer data) -> gboolean {
    auto* self = static_cast<MeshseqAudioOutput*>(data);
    self->failure_source_ = 0;
    self->Close();
    return G_SOURCE_REMOVE;
  }, this);
}

void MeshseqAudioOutput::Close() {
  // Detach every callback before cancelling operations or disconnecting.
  if (stream_) { pa_stream_set_state_callback(stream_, nullptr, nullptr); }
  if (context_) { pa_context_set_state_callback(context_, nullptr, nullptr); }
  if (open_timeout_) { g_source_remove(open_timeout_); open_timeout_ = 0; }
  if (failure_source_) { g_source_remove(failure_source_); failure_source_ = 0; }
  auto opening = std::move(opening_);
  auto operations = std::move(operations_);
  for (auto& op : operations) {
    if (op->timeout) { g_source_remove(op->timeout); }
    if (op->operation) { pa_operation_cancel(op->operation); pa_operation_unref(op->operation); }
  }
  if (stream_) { pa_stream_disconnect(stream_); pa_stream_unref(stream_); stream_ = nullptr; }
  if (context_) { pa_context_disconnect(context_); pa_context_unref(context_); context_ = nullptr; }
  if (loop_) { pa_glib_mainloop_free(loop_); loop_ = nullptr; }
  written_ = 0; position_ = 0; paused_ = false; started_ = false; failed_ = false;
  if (opening) { opening(false); }
  for (auto& op : operations) { op->completion(false); }
}

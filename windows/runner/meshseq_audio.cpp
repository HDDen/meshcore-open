#include "meshseq_audio.h"
#include <flutter/standard_method_codec.h>
#include <algorithm>

namespace {
using Value = flutter::EncodableValue;
using Map = flutter::EncodableMap;
const Value* Field(const Map* args, const char* name) {
  if (!args) return nullptr;
  const auto found = args->find(Value(name));
  return found == args->end() ? nullptr : &found->second;
}
int64_t Number(const Value* value) {
  if (!value) return -2;
  if (const auto* n = std::get_if<int64_t>(value)) return *n;
  if (const auto* n = std::get_if<int32_t>(value)) return *n;
  return -2;
}
}
MeshseqAudio::MeshseqAudio(flutter::BinaryMessenger* messenger) {
  channel_ = std::make_unique<flutter::MethodChannel<Value>>(messenger,
      "mco_advanced/meshseq_audio", &flutter::StandardMethodCodec::GetInstance());
  channel_->SetMethodCallHandler([this](const auto& call, auto result) {
    const auto* args = call.arguments() ? std::get_if<Map>(call.arguments()) : nullptr;
    const auto id = Number(Field(args, "id"));
    const auto error = [&]() { Close(); result->Error("meshseq_audio", "Audio output unavailable"); };
    if (call.method_name() == "open") {
      Close();
      if (Number(Field(args, "rate")) != 32000) { error(); return; }
      WAVEFORMATEX f{};
      f.wFormatTag = WAVE_FORMAT_PCM; f.nChannels = 1; f.nSamplesPerSec = 32000;
      f.wBitsPerSample = 16; f.nBlockAlign = 2; f.nAvgBytesPerSec = 64000;
      if (waveOutOpen(&device_, WAVE_MAPPER, &f, 0, 0, CALLBACK_NULL) != MMSYSERR_NOERROR) {
        device_ = nullptr; error(); return;
      }
      id_ = id; result->Success();
    } else if (call.method_name() == "write") {
      if (id != id_) { result->Success(); return; }
      Collect();
      const auto* value = Field(args, "pcm");
      const auto* pcm = value ? std::get_if<std::vector<uint8_t>>(value) : nullptr;
      if (!device_ || !pcm || pcm->empty() || pcm->size() > 16384 || pcm->size() % 2 || buffers_.size() >= 8) {
        error(); return;
      }
      auto buffer = std::make_unique<Buffer>();
      buffer->bytes = *pcm;
      buffer->header.lpData = reinterpret_cast<LPSTR>(buffer->bytes.data());
      buffer->header.dwBufferLength = static_cast<DWORD>(pcm->size());
      if (waveOutPrepareHeader(device_, &buffer->header, sizeof(WAVEHDR)) != MMSYSERR_NOERROR) { error(); return; }
      if (waveOutWrite(device_, &buffer->header, sizeof(WAVEHDR)) != MMSYSERR_NOERROR) {
        waveOutUnprepareHeader(device_, &buffer->header, sizeof(WAVEHDR)); error(); return;
      }
      written_ += pcm->size() / 2;
      buffers_.push_back(std::move(buffer)); result->Success();
    } else if (call.method_name() == "position") {
      if (id != id_ || !device_) { result->Success(Value(int64_t{0})); return; }
      MMTIME time{}; time.wType = TIME_SAMPLES;
      if (waveOutGetPosition(device_, &time, sizeof(time)) != MMSYSERR_NOERROR) { error(); return; }
      const auto frames = time.wType == TIME_SAMPLES ? static_cast<uint64_t>(time.u.sample)
          : time.wType == TIME_BYTES ? static_cast<uint64_t>(time.u.cb) / 2
          : static_cast<uint64_t>(time.u.ms) * 32000 / 1000;
      Collect(); result->Success(Value(static_cast<int64_t>(std::min(written_, frames))));
    } else if (call.method_name() == "pause" || call.method_name() == "resume") {
      if (id == id_ && device_) {
        const auto status = call.method_name() == "pause" ? waveOutPause(device_) : waveOutRestart(device_);
        if (status != MMSYSERR_NOERROR) { error(); return; }
      }
      result->Success();
    } else if (call.method_name() == "close") {
      if (id == id_) Close();
      result->Success();
    } else { result->NotImplemented(); }
  });
}
void MeshseqAudio::Collect() {
  buffers_.erase(std::remove_if(buffers_.begin(), buffers_.end(), [this](const auto& b) {
    if (!(b->header.dwFlags & WHDR_DONE)) return false;
    return waveOutUnprepareHeader(device_, &b->header, sizeof(WAVEHDR)) == MMSYSERR_NOERROR;
  }), buffers_.end());
}
void MeshseqAudio::Close() {
  if (device_) {
    waveOutReset(device_);
    for (const auto& b : buffers_) waveOutUnprepareHeader(device_, &b->header, sizeof(WAVEHDR));
    waveOutClose(device_); device_ = nullptr;
  }
  buffers_.clear(); id_ = -1; written_ = 0;
}
MeshseqAudio::~MeshseqAudio() { channel_->SetMethodCallHandler(nullptr); Close(); }

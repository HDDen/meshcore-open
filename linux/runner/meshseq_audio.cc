#include "meshseq_audio.h"

#include <cstring>
#include <memory>

namespace {
FlValue* Field(FlValue* args, const char* name) {
  return args && fl_value_get_type(args) == FL_VALUE_TYPE_MAP
      ? fl_value_lookup_string(args, name) : nullptr;
}
int64_t Number(FlValue* value) {
  return value && fl_value_get_type(value) == FL_VALUE_TYPE_INT
      ? fl_value_get_int(value) : -2;
}
void Reply(FlMethodCall* call, bool success) {
  if (success) { fl_method_call_respond_success(call, nullptr, nullptr); }
  else { fl_method_call_respond_error(call, "meshseq_audio",
      "Audio output unavailable", nullptr, nullptr); }
}
MeshseqAudioOutput::Completion Pending(FlMethodCall* call) {
  auto owned = std::shared_ptr<FlMethodCall>(FL_METHOD_CALL(g_object_ref(call)),
      [](FlMethodCall* value) { g_object_unref(value); });
  return [owned](bool success) { Reply(owned.get(), success); };
}
}

MeshseqAudio::MeshseqAudio(FlBinaryMessenger* messenger) {
  g_autoptr(FlStandardMethodCodec) codec = fl_standard_method_codec_new();
  channel_ = fl_method_channel_new(messenger, "mco_advanced/meshseq_audio", FL_METHOD_CODEC(codec));
  fl_method_channel_set_method_call_handler(channel_,
      [](FlMethodChannel*, FlMethodCall* call, gpointer data) {
        static_cast<MeshseqAudio*>(data)->Handle(call);
      }, this, nullptr);
}

MeshseqAudio::~MeshseqAudio() {
  fl_method_channel_set_method_call_handler(channel_, nullptr, nullptr, nullptr);
  output_.Close();
  g_clear_object(&channel_);
}

void MeshseqAudio::Handle(FlMethodCall* call) {
  auto* args = fl_method_call_get_args(call);
  const auto id = Number(Field(args, "id"));
  const char* method = fl_method_call_get_name(call);
  if (std::strcmp(method, "open") == 0) {
    output_.Close(); id_ = -1;
    if (id < 0 || Number(Field(args, "rate")) != 32000) { Reply(call, false); return; }
    id_ = id;
    output_.Open(Pending(call));
  } else if (std::strcmp(method, "position") == 0) {
    int64_t frames = 0;
    if (id == id_ && !output_.Position(&frames)) { Reply(call, false); return; }
    g_autoptr(FlValue) result = fl_value_new_int(frames);
    fl_method_call_respond_success(call, result, nullptr);
  } else if (std::strcmp(method, "close") == 0) {
    if (id == id_) { id_ = -1; output_.Close(); }
    Reply(call, true);
  } else if (std::strcmp(method, "write") == 0) {
    if (id != id_) { Reply(call, true); return; }
    auto* value = Field(args, "pcm");
    Reply(call, value && fl_value_get_type(value) == FL_VALUE_TYPE_UINT8_LIST &&
        output_.Write(fl_value_get_uint8_list(value), fl_value_get_length(value)));
  } else if (std::strcmp(method, "pause") == 0 || std::strcmp(method, "resume") == 0) {
    if (id != id_) { Reply(call, true); return; }
    output_.Pause(std::strcmp(method, "pause") == 0, Pending(call));
  } else { fl_method_call_respond_not_implemented(call, nullptr); }
}

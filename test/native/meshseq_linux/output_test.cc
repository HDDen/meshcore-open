#include "meshseq_audio_output.h"

#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>

namespace {
void Check(bool condition, const char* message) {
  if (!condition) { throw std::runtime_error(message); }
}
void Spin(int milliseconds) {
  const auto end = g_get_monotonic_time() + milliseconds * 1000;
  do {
    while (g_main_context_iteration(nullptr, FALSE)) {}
    g_usleep(1000);
  } while (g_get_monotonic_time() < end);
}
void Wait(const std::function<bool()>& ready) {
  const auto end = g_get_monotonic_time() + 7000000;
  while (!ready()) {
    Check(g_get_monotonic_time() < end, "Timed out waiting for audio operation");
    Spin(2);
  }
}
void Open(MeshseqAudioOutput& output) {
  bool completed = false, succeeded = false;
  output.Open([&](bool success) { completed = true; succeeded = success; });
  try { Wait([&] { return completed; }); }
  catch (...) { output.Close(); throw; }
  Check(succeeded, "Cannot open the private PulseAudio null sink");
}
void Pause(MeshseqAudioOutput& output, bool paused) {
  bool completed = false, succeeded = false;
  output.Pause(paused, [&](bool success) { completed = true; succeeded = success; });
  try { Wait([&] { return completed; }); }
  catch (...) { output.Close(); throw; }
  Check(succeeded, "Pause/resume operation failed");
}
int64_t Position(MeshseqAudioOutput& output) {
  int64_t value = -1;
  Check(output.Position(&value), "Cannot read playback position");
  return value;
}
}

int main() {
  try {
    MeshseqAudioOutput output;
    int64_t position = -1;
    Check(!output.Position(&position), "Closed output exposed a playback clock");
    const auto* configured_server = g_getenv("PULSE_SERVER");
    Check(configured_server != nullptr, "Run this test through CTest's private sound server");
    const std::string server = configured_server;
    g_setenv("PULSE_SERVER", "unix:/nonexistent/meshseq-test-server", TRUE);
    bool completed = false, succeeded = true;
    output.Open([&](bool success) { completed = true; succeeded = success; });
    Wait([&] { return completed; });
    Check(!succeeded, "Missing server was not reported as an error");
    g_setenv("PULSE_SERVER", server.c_str(), TRUE);

    Open(output);
    Check(Position(output) == 0, "New stream must start at zero");
    std::vector<uint8_t> pcm(64000, 0);
    Check(!output.Write(pcm.data(), 3), "Odd PCM byte count was accepted");
    Check(!output.Write(pcm.data(), 64002), "Oversized PCM was accepted");
    Pause(output, true);
    Check(output.Write(pcm.data(), pcm.size()), "One-second PCM write failed");
    Spin(300);
    Check(Position(output) == 0, "PCM started while paused before the first write");
    Pause(output, false);
    Wait([&] { return Position(output) > 800; });
    Pause(output, true);
    const auto frozen = Position(output);
    Check(output.Write(pcm.data(), pcm.size()), "Cannot retain queued PCM on pause");
    Spin(350);
    Check(Position(output) == frozen, "Paused clock moved or queue was consumed");
    Pause(output, false);
    Wait([&] { return Position(output) > frozen; });
    Wait([&] { return Position(output) == 64000; });
    Spin(300);
    Check(Position(output) == 64000, "Underrun counted silence as PCM");
    Check(output.Write(pcm.data(), pcm.size()), "Cannot continue after underrun");
    Check(Position(output) < 65000, "Newly queued PCM was counted as already played");
    Wait([&] { return Position(output) == 96000; });
    output.Close();
    Check(!output.Position(&position), "Close did not release the stream");
    Open(output);
    Check(Position(output) == 0, "Replacement stream retained an old position");
    Check(output.Write(pcm.data(), pcm.size()), "Replacement stream cannot play");
    output.Close();

    int callbacks = 0;
    bool cancelled_succeeded = false;
    output.Open([&](bool success) {
      cancelled_succeeded = success; callbacks++;
    });
    output.Close();
    Spin(100);
    Check(callbacks == 1, "Cancelled open did not complete exactly once");
    Check(!cancelled_succeeded, "Cancelled open succeeded");
    {
      MeshseqAudioOutput pending;
      pending.Open([&](bool success) {
        cancelled_succeeded = success; callbacks++;
      });
    }
    Spin(100);
    Check(callbacks == 2, "Destruction leaked a pending open");
    Check(!cancelled_succeeded, "Destroyed output completed opening");
    std::cout << "Linux audio: open/retry, PCM bounds, pause/resume, underrun, replacement and cancellation passed\n";
    return 0;
  } catch (const std::exception& error) {
    std::cerr << error.what() << '\n';
    return 1;
  }
}

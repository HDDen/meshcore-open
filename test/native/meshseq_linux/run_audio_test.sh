#!/usr/bin/env bash
set -euo pipefail
if ! command -v pulseaudio >/dev/null; then
  echo 'Tests need the pulseaudio daemon (an isolated null sink; no hardware is used).' >&2
  exit 1
fi
scratch=$(mktemp -d "${TMPDIR:-/tmp}/meshseq-audio.XXXXXXXX")
server_pid=''
cleanup() {
  if [[ -n "$server_pid" ]]; then
    kill "$server_pid" 2>/dev/null || true
    wait "$server_pid" 2>/dev/null || true
  fi
  rm -rf -- "$scratch"
}
trap cleanup EXIT
export PULSE_RUNTIME_PATH="$scratch"
export PULSE_SERVER="unix:$scratch/native"
pulseaudio -n --daemonize=no --exit-idle-time=-1 --use-pid-file=no --log-target=stderr \
  --load='module-null-sink sink_name=meshseq_test rate=32000 channels=1 channel_map=mono' \
  --load="module-native-protocol-unix socket=$scratch/native auth-anonymous=1" \
  >"$scratch/server.log" 2>&1 &
server_pid=$!
for ((i=0; i<100; i++)); do
  if [[ -S "$scratch/native" ]]; then break; fi
  if ! kill -0 "$server_pid" 2>/dev/null; then cat "$scratch/server.log" >&2; exit 1; fi
  sleep .05
done
if [[ ! -S "$scratch/native" ]]; then cat "$scratch/server.log" >&2; exit 1; fi
if ! "$1"; then cat "$scratch/server.log" >&2; exit 1; fi

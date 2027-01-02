#!/usr/bin/env bash
# Runs test/firmware against the real MeshCore firmware: MeshBench
# (https://github.com/MeshBench/meshbench) starts two companions and a repeater
# on this computer and simulates only the radio chip and the air between them.
#
#   MESHBENCH=/path/to/meshbench scripts/test_real_firmware.sh
#
# Set FLUTTER to use another flutter binary. The first run downloads the
# firmware builds.
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
meshbench="${MESHBENCH:-meshbench}"
log="$(mktemp)"
server=''
# shellcheck disable=SC2329 # called by the trap
cleanup() {
  [[ -z "$server" ]] || kill "$server" 2>/dev/null || true
  rm -f "$log"
}
trap cleanup EXIT

"$meshbench" serve -quiet -fixture "$root/test/firmware/network.json" >"$log" 2>&1 &
server=$!

endpoint=''
for _ in {1..240}; do
  endpoint="$(grep -oE '127\.0\.0\.1:[0-9]+' "$log" | head -n 1 || true)"
  [[ -z "$endpoint" ]] || break
  if ! kill -0 "$server" 2>/dev/null; then break; fi
  sleep 0.5
done
if [[ -z "$endpoint" ]]; then
  echo 'MeshBench did not start:' >&2
  cat "$log" >&2
  exit 1
fi

cd "$root"
MESHCORE_TEST_NODE="$endpoint" "${FLUTTER:-flutter}" test --no-pub "$@" test/firmware

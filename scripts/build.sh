#!/usr/bin/env bash
# Builds with the output redirected to a file.
# Never call `bun run build` directly: piping it into head/tail sends SIGPIPE mid-build,
# leaving .next inconsistent — pages then render from SSR with hydration silently dead
# and no console error (Session 15).
set -euo pipefail
cd "$(dirname "$0")/.."

bash scripts/preflight.sh

log="${BUILD_LOG:-.next-build.log}"
if ! bun run build >"$log" 2>&1; then
  tail -n 40 "$log" >&2
  printf 'build failed — full log: %s\n' "$log" >&2
  exit 1
fi

tail -n 8 "$log"

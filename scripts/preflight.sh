#!/usr/bin/env bash
# Refuses to work while a server already holds the dev port.
# `fuser -k 3000/tcp` does not kill `next start` on this machine (Session 15), so the
# PID is printed instead of trying to kill it.
set -uo pipefail

port="${PORT:-3000}"

listeners="$(ss -ltnp 2>/dev/null | grep -E "[:.]${port}([[:space:]]|$)" || true)"
if [ -n "$listeners" ]; then
  printf 'port %s is already in use:\n%s\n\nkill the PID above, then retry\n' "$port" "$listeners" >&2
  exit 1
fi

if pgrep -f 'next-server' >/dev/null 2>&1; then
  printf 'a next-server process is running:\n' >&2
  pgrep -af 'next-server' >&2
  printf 'stop it first — build and dev share .next, so a build wipes the dev manifest\n' >&2
  exit 1
fi

printf 'preflight ok: port %s free, no next-server running\n' "$port"

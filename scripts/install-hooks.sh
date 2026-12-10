#!/usr/bin/env bash
# Installs lefthook's git hooks, then repairs them.
#
# lefthook writes this repo's absolute path into the hook unquoted, and that path
# contains ( ) — /bin/sh then fails to parse the hook body, so every commit dies with
# `Syntax error: word unexpected (expecting ")")` (Session 13). The repair below only
# runs when `sh -n` already reports the file broken.
set -euo pipefail
cd "$(git rev-parse --show-toplevel)"

bunx lefthook install

for hook in .git/hooks/pre-commit .git/hooks/commit-msg; do
  [ -f "$hook" ] || continue
  if sh -n "$hook" 2>/dev/null; then
    continue
  fi

  sed -i -E 's#(^|[[:space:]])(/[^"[:space:]]*/lefthook)($|[[:space:]])#\1"\2"\3#g' "$hook"

  if ! sh -n "$hook" 2>/dev/null; then
    printf 'could not repair %s — quote the lefthook path by hand or commits will fail\n' "$hook" >&2
    exit 1
  fi
  printf 'quoted the lefthook path in %s\n' "$hook"
done

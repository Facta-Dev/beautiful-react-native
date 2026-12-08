#!/usr/bin/env bash
# knowledge-sync — Claude Code PostToolUse hook (Write|Edit|MultiEdit|
# NotebookEdit): after any edit, refresh the repo's code knowledge in the
# background, never blocking the session:
#   codegraph sync -q <root>   when a .codegraph/ index exists (incremental;
#                              safe alongside the MCP daemon's writer lock)
#   graphify update <root>     when graphify-out/graph.json exists (AST-only,
#                              no LLM; 600s cap — the same budget graphify's
#                              own post-commit hook uses)
# Debounce: the per-repo lock is taken before the settle sleep, so a burst of
# edits coalesces into one sync and later edits skip while a sync runs; the
# next edit after a sync finishes picks up any change it missed (eventual
# consistency per repo).
# ponytail: per-user mkdir lock (portable, no GNU flock) keyed by a hash of
# the repo root; a shared per-repo daemon/queue is the upgrade if cross-repo
# bursts become hot.
set -u
input=$(cat)
c=$(printf '%s' "$input" | python3 -c 'import json,sys
try: print(json.load(sys.stdin).get("cwd") or "")
except Exception: pass' 2>/dev/null)
[ -n "$c" ] && [ -d "$c" ] || exit 0
root=$(git -C "$c" rev-parse --show-toplevel 2>/dev/null) || exit 0
[ -z "$root" ] && exit 0
# Portable per-user lock: mkdir is atomic on every POSIX shell (no GNU flock),
# and $XDG_RUNTIME_DIR / ~/.cache is private (not world-writable /tmp). The
# hash uses shasum where present (macOS) and falls back to POSIX cksum.
lock_dir="${XDG_RUNTIME_DIR:-$HOME/.cache}/knowledge-sync"
mkdir -p "$lock_dir" 2>/dev/null || exit 0
lock="$lock_dir/$(printf '%s' "$root" | shasum -a 256 2>/dev/null | cut -d' ' -f1 || printf '%s' "$root" | cksum | cut -d' ' -f1).lock"
mkdir "$lock" 2>/dev/null || exit 0   # another sync owns this repo; the next edit retries
(
  nohup bash -c '
    lock=$1; d=$2
    trap "rmdir \"$lock\" 2>/dev/null" EXIT
    sleep 2
    if [ -d "$d/.codegraph" ]; then
      if command -v timeout >/dev/null 2>&1; then timeout 120 codegraph sync -q "$d"
      else codegraph sync -q "$d"; fi
    fi
    if [ -f "$d/graphify-out/graph.json" ]; then
      if command -v timeout >/dev/null 2>&1; then timeout 600 graphify update "$d"
      else graphify update "$d"; fi
    fi
  ' bash "$lock" "$root" >/dev/null 2>&1 &
) 2>/dev/null
exit 0

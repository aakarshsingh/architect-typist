#!/usr/bin/env bash
# Run eval cases through Antigravity, each in its own throwaway folder.
# Tests the INSTALLED plugin, so reinstall it from this clone first.
# Usage: evals/run-agy.sh <model> [case...]   (default: every case)
# Headless agy ends a run that asks for a shell, so the prompt says there
# is none. The Claude runs have no shell either.
# Replies and final files go to evals/results/agy-<model>-<time>/.
set -euo pipefail

root="$(cd "$(dirname "$0")" && pwd)"
model="${1:?usage: evals/run-agy.sh <model> [case...]}"
shift
out="$root/results/agy-$model-$(date +%Y%m%d-%H%M%S)"
mkdir -p "$out"
[ "$#" -gt 0 ] || set -- $(cd "$root" && ls */fixture.sh | xargs -n1 dirname)

run_case() {
  local name=$1 work prompt
  work=$(mktemp -d)
  cd "$work"
  git init -q
  bash "$root/$name/fixture.sh"
  prompt=$(tr -d '\r' < "$root/$name/prompt.md" |
    awk 'n < 2 && /^---$/ {n++; next} n == 2')
  prompt+=$'\n\nThis session has no shell. Use only file tools.'
  agy --model "$model" --mode accept-edits --sandbox \
    --print-timeout 300s -p "$prompt" > "$out/$name.md" 2>&1 ||
    { echo "INVALID $name: agy failed, see $out/$name.md"
      touch "$out/failed"; return; }
  mkdir -p "$out/$name"
  cp -r . "$out/$name/"
  rm -rf "$out/$name/.git"
  echo "done $name"
}

# Four at a time, so a full pass stays short.
for name in "$@"; do
  while [ "$(jobs -rp | wc -l)" -ge 4 ]; do sleep 1; done
  (run_case "$name") &
done
wait
echo "results: $out"
[ ! -e "$out/failed" ]

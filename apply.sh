#!/usr/bin/env bash
# Apply one patch set to a synced ROM source tree.
# usage: ./apply.sh <set> <ROM source folder>     e.g. ./apply.sh lunaris-16.2 ~/lunaris
# Safe to run again: projects that already have the set are skipped. Stops at the first conflict.
set -euo pipefail
here=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
set_=${1:-}; rom=${2:-}
if [ -z "$set_" ] || [ -z "$rom" ] || [ ! -d "$here/$set_" ]; then
  echo "usage: $0 <set> <ROM source folder>"; echo "sets:"; for d in "$here"/*/; do echo "  $(basename "$d")"; done; exit 1
fi
rom=$(cd "$rom" && pwd); ref="refs/everpal-patches/$set_"
mapfile -t projects < <(cd "$here/$set_" && find . -name INFO -printf '%h\n' | sed 's|^\./||' | sort)

# Check everything first, so a missing or dirty project stops the run before anything changes.
for p in "${projects[@]}"; do
  [ -e "$rom/$p/.git" ] || { echo "ERROR: $p is not in $rom (run repo sync first)"; exit 1; }
  [ -z "$(git -C "$rom/$p" status --porcelain --untracked-files=no)" ] || { echo "ERROR: $p has uncommitted changes"; exit 1; }
done
for p in "${projects[@]}"; do
  d="$here/$set_/$p"; g=(git -C "$rom/$p")
  if "${g[@]}" merge-base --is-ancestor "$ref" HEAD 2>/dev/null; then echo "skip  $p (already applied)"; continue; fi
  old=$("${g[@]}" rev-parse HEAD); base=$(sed -n 's/^base: //p' "$d/INFO")
  [ "$old" = "$base" ] || echo "note  $p is at ${old:0:9}, patches were made on ${base:0:9}"
  if ! "${g[@]}" am -q -3 "$d"/*.patch; then
    "${g[@]}" am --abort || true
    echo "ERROR: conflict in $p. It was put back to ${old:0:9}; projects before it keep their patches."; exit 1
  fi
  "${g[@]}" update-ref "$ref" HEAD
  echo "ok    $p ($(find "$d" -name '*.patch' | wc -l) patches; undo: git -C $p reset --keep ${old:0:12})"
done
echo "Done: $set_"

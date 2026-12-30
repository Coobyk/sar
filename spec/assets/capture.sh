#!/bin/sh
# Captures CLI behavior of a sar binary against the fixtures in spec/assets/fixtures.
# Usage: spec/assets/capture.sh /path/to/sar
BIN=$(cd "$(dirname "$1")" && pwd)/$(basename "$1")
ROOT=$(dirname "$0")
FIX="$ROOT/fixtures"
mkdir -p "$FIX/no-sarc"

run() {
  label=$1
  dir=$2
  shift 2
  printf '\n### %s\n$ (cd %s && sar %s)\n' "$label" "$dir" "$*"
  out=$(cd "$FIX/$dir" && "$BIN" "$@" 2>/tmp/sar-capture-err)
  code=$?
  printf 'stdout: %s\n' "$(printf '%s' "$out" | sed -n 'l' | head -40)"
  printf 'stderr: %s\n' "$(sed -n 'l' /tmp/sar-capture-err | head -10)"
  printf 'exit: %s\n' "$code"
}

run "list basic" basic
run "run build" basic build
run "run unknown" basic nope
run "extra args" basic build extra
run "no sarc" no-sarc
run "empty list" empty
run "comments list" comments
run "comments build" comments build
run "comments install" comments install
run "comments install-space" comments "install "
run "no-colon list" no-colon
run "no-colon build" no-colon build
run "dup list" dup
run "dup build" dup build
run "fail1" fail fail1
run "fail3" fail fail3
run "longline" longline long
run "signal" signal signal

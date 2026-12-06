#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
input='[3] [bksp]'
test "$(printf '%s\n' "$input" | sh ./run.sh --part 1)" = 369
test "$(printf '%s\n' "$input" | sh ./run.sh --part 2)" = 3702

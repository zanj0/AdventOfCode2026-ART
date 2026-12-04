#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
input='a?
ba'
test "$(printf '%s\n' "$input" | sh ./run.sh --part 1)" = 3
test "$(printf '%s\n' "$input" | sh ./run.sh --part 2)" = 3
test "$(printf 'ab\nab\n' | sh ./run.sh --part 1)" = 4
test "$(printf 'ab\nab\n' | sh ./run.sh --part 2)" = 2

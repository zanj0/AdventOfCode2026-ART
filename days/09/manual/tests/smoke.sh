#!/bin/sh
set -eu
cd "$(dirname "$0")/.."

# The four corners are known. Closing either short loop would split the board.
input='#F..7#
#L..J#'

test "$(printf '%s\n' "$input" | sh ./run.sh --part 1)" = "96060"
test "$(printf '%s\n' "$input" | sh ./run.sh --part 2)" = "126078"

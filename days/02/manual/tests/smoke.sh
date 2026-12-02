#!/bin/sh
set -eu

cd "$(dirname "$0")/.."
input=$(printf 'o\nrr\n')
part1=$(printf '%s\n' "$input" | sh ./run.sh --part 1)
part2=$(printf '%s\n' "$input" | sh ./run.sh --part 2)
test "$part1" = 13
test "$part2" = "$(printf '1\n12')"

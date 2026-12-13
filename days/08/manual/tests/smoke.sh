#!/bin/sh
set -eu
cd "$(dirname "$0")/.."

# The requested slice spans the end of the seed and several mirrored blocks.
input='base abcdef
start = 1
length = 16'

test "$(printf '%s\n' "$input" | sh ./run.sh --part 1)" = "abcdefacbedcafed"
test "$(printf '%s\n' "$input" | sh ./run.sh --part 2)" = "caebcafeefacdbca"

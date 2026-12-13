#!/bin/sh
set -eu
cd "$(dirname "$0")/.."

# Infer X from the two constraints on C.
input='SHOVEL is between A and B
A is at 2,4
B is -12,+10 from A
C is between X and A
C is +1,-2 from SHOVEL'

test "$(printf '%s\n' "$input" | sh ./run.sh --part 1)" = "-4,9"
test "$(printf '%s\n' "$input" | sh ./run.sh --part 2)" = "-8,10"

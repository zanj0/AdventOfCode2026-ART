#!/bin/sh
set -eu
cd "$(dirname "$0")/.."

input='#####
#@.S#
#####

#########
#@S.#.S@#
#########'

test "$(printf '%s\n' "$input" | sh ./run.sh --part 1)" = "4"
test "$(printf '%s\n' "$input" | sh ./run.sh --part 2)" = "6"

#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
check() {
    result=$(printf '%s\n' "$1" | sh ./run.sh --part "$2")
    test "$result" = "$3"
}
grid='###
###
###'
check "$grid" 1 5
check "$grid" 2 6
diamond='.#.
#.#
.#.'
check "$diamond" 1 0
check "$diamond" 2 1

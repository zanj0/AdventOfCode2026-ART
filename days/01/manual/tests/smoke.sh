#!/bin/sh
set -eu

runner="$(dirname "$0")/../run.sh"
# Frequencies for 2, 5, 7, and 11 are four, three, two, and one.
for part in 1 2; do
    actual=$(printf '%s\n' 2 5 2 7 5 11 2 7 5 2 | sh "$runner" --part "$part")
    case "$part" in
        1) expected=70 ;;
        2) expected=385 ;;
    esac
    if [ "$actual" != "$expected" ]; then
        echo "Part $part expected $expected, got $actual" >&2
        exit 1
    fi
done

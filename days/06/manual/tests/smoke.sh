#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
input=$(mktemp)
trap 'rm -f "$input"' EXIT

# A 31-by-31 grid whose top-left coordinate is (29,30).
awk '
    function node(r, c) {
        if (r == 18 && c == 0) return 1
        if (r == 0 && c == 29) return 2
        if (r == 27 && c == 5) return 3
        if (r == 3 && c == 9) return 2026
        return 10000 + 31 * r + c
    }
    BEGIN {
        for (r = 0; r < 31; r++) {
            for (c = 0; c < 31; c++) {
                if (r == 30 && c == 30) continue
                printf "%d-", node(r, c)
                if (c < 30) printf "%d", node(r, c + 1)
                if (c < 30 && r < 30) printf ","
                if (r < 30) printf "%d", node(r + 1, c)
                printf "\n"
            }
        }
    }
' > "$input"

test "$(sh ./run.sh --part 1 < "$input")" = 10480
test "$(sh ./run.sh --part 2 < "$input")" = 32,39

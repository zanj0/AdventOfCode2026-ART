#!/bin/sh
set -eu

if [ "$#" -ne 2 ] || [ "$1" != "--part" ]; then
    echo 'Usage: run.sh --part 1|2' >&2
    exit 2
fi
case "$2" in
    1|2) ;;
    *) echo 'Expected part 1 or 2' >&2; exit 2 ;;
esac

# Run before filtering so a failure in the solver reaches the caller.
output=$(java -jar "$(dirname "$0")/day06.jar")
printf '%s\n' "$output" | awk -v part="$2" '
    $1 == "Part" && $2 == part ":" && NF == 3 {
        if ((part == 1 && $3 ~ /^[0-9]+$/) ||
            (part == 2 && $3 ~ /^-?[0-9]+,-?[0-9]+$/)) {
            print $3
            found = 1
        }
    }
    END { if (!found) exit 1 }
'

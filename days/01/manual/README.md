# Day 1 · Kotlin

[Advent of Code 2026, Day 1](https://adventofcode.com/2026/day/1)

## Implementation

The solution counts identical input lines and sorts the distinct values by frequency. It multiplies the three most frequent for Part 1 and the three least frequent for Part 2. The sort includes each original line as a second key to break ties by the text of the line. One possible improvement is to reuse the counts between parts. The smoke test checks both products after changes.

## Build and test

Build from the repository root. The Dockerfile uses Kotlin 2.2.21 and Java 21. Both parts are tested during the build.

```sh
docker build -f days/01/manual/Dockerfile -t advent-day01-kotlin .
docker run --rm -i advent-day01-kotlin --part 1 < .private/inputs/01.txt
docker run --rm -i advent-day01-kotlin --part 2 < .private/inputs/01.txt
docker run --rm --entrypoint sh advent-day01-kotlin tests/smoke.sh
```

The container prints the selected answer on stdout and timing on stderr.

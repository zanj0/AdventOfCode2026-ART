# Day 2 · Kotlin

[Advent of Code 2026, Day 2](https://adventofcode.com/2026/day/2)

Part 1 walks the six-color cycle for each input line and totals the steps. Part 2 groups equal colors, tries each ordering of those groups, and prints the highest score for each line. The repeated construction of candidate strings is one possible place to reduce allocations.

Build from the repository root with Docker. The image uses Kotlin 2.2.21 and Java 21. The build runs a two-line smoke test for both parts.

```sh
docker build -f days/02/manual/Dockerfile -t advent-day02-kotlin .
docker run --rm -i advent-day02-kotlin --part 1 < .private/inputs/02.txt
docker run --rm -i advent-day02-kotlin --part 2 < .private/inputs/02.txt
```

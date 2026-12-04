# Day 4 · Kotlin

For each candidate period, the solver checks whether the known characters at each position modulo that period agree. A question mark can match any character. Part 1 sums the shortest periods of individual lines. Part 2 finds the shortest period after concatenating all lines.

Build from the repository root. The image runs the smoke tests during the build.

```sh
docker build -f days/04/manual/Dockerfile -t advent-day04-kotlin .
docker run --rm -i advent-day04-kotlin --part 1 < .private/inputs/04.txt
docker run --rm -i advent-day04-kotlin --part 2 < .private/inputs/04.txt
```

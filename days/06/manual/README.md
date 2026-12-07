# Day 6 · Kotlin

The solver reads grid connections from standard input. Part 1 returns the center node. Part 2 returns the coordinates of node 2026 as a comma-separated pair.

Build from the repository root. The image runs the smoke tests during the build.

```sh
docker build -f days/06/manual/Dockerfile -t advent-day06-kotlin .
docker run --rm -i advent-day06-kotlin --part 1 < .private/inputs/06.txt
docker run --rm -i advent-day06-kotlin --part 2 < .private/inputs/06.txt
```

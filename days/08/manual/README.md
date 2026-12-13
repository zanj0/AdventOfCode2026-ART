# Day 8 · Kotlin

The solver reads a seed string, a starting position and a length from standard input. It traces each requested character back through mirrored blocks to the seed. Part 2 shifts the starting position by 100,000,000,000,000.

Build from the repository root. The image runs the smoke tests during the build.

```sh
docker build -f days/08/manual/Dockerfile -t advent-day08-kotlin .
docker run --rm -i advent-day08-kotlin --part 1 < .private/inputs/08.txt
docker run --rm -i advent-day08-kotlin --part 2 < .private/inputs/08.txt
```

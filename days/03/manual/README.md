# Day 3 · Kotlin

Part 1 checks pairs of marked cells in each row for a matching bottom edge. Part 2 rotates the vector between two marked cells by a quarter turn to locate the other corners. The solver reads a rectangular grid from standard input.

Build from the repository root. The image uses Kotlin 2.2.21 and Java 21. Its smoke tests check a filled grid and a tilted square.

```sh
docker build -f days/03/manual/Dockerfile -t advent-day03-kotlin .
docker run --rm -i advent-day03-kotlin --part 1 < .private/inputs/03.txt
docker run --rm -i advent-day03-kotlin --part 2 < .private/inputs/03.txt
```

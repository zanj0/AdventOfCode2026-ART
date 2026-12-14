# Day 9 · Kotlin

The solver reads a rectangular grid from standard input. Part 1 narrows the possible connections at each tile and totals the printing cost of the determined traces. Part 2 uses union-find to rule out connections that would close a loop early.

The image uses Kotlin 2.2.21 and Java 21. Its smoke test checks the cost before and after ruling out two short loops. A possible optimization is to revisit only the neighbors of tiles that change.

Build from the repository root. The image runs the smoke tests during the build.

```sh
docker build -f days/09/manual/Dockerfile -t advent-day09-kotlin .
docker run --rm -i advent-day09-kotlin --part 1 < .private/inputs/09.txt
docker run --rm -i advent-day09-kotlin --part 2 < .private/inputs/09.txt
```

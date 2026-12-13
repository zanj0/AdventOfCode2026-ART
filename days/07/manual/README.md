# Day 7 · Kotlin

The solver reads location rules from standard input. Part 1 follows the rules recursively and caches coordinates to locate SHOVEL. Part 2 solves the coordinate equations for X by Gaussian elimination with fractions. Each part returns a comma-separated pair.

Build from the repository root. The image runs the smoke tests during the build.

```sh
docker build -f days/07/manual/Dockerfile -t advent-day07-kotlin .
docker run --rm -i advent-day07-kotlin --part 1 < .private/inputs/07.txt
docker run --rm -i advent-day07-kotlin --part 2 < .private/inputs/07.txt
```

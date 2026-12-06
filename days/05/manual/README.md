# Day 5 · Kotlin

The solver reads the microwave buttons from standard input and prints the sum of the distinct display values it reaches for each part.

Build from the repository root. The image runs the smoke tests during the build.

```sh
docker build -f days/05/manual/Dockerfile -t advent-day05-kotlin .
docker run --rm -i advent-day05-kotlin --part 1 < .private/inputs/05.txt
docker run --rm -i advent-day05-kotlin --part 2 < .private/inputs/05.txt
```

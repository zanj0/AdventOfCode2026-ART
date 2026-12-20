# Day 10 · Kotlin

Each blank-line-separated region has its own robots and shelters. Part 1 runs a multi-source breadth-first search from the shelters and adds the distances of the robots. Part 2 searches the joint robot positions using the largest remaining individual distance as a lower bound on broadcast moves. Each part multiplies its results across regions.

The image uses Kotlin 2.2.21 and Java 21. The smoke test includes a pair of robots that start on opposite sides of their shelters. They need two individual moves in total, or three broadcasts.

Build from the repository root. The image runs the smoke tests during the build.

```sh
docker build -f days/10/manual/Dockerfile -t advent-day10-kotlin .
docker run --rm -i advent-day10-kotlin --part 1 < .private/inputs/10.txt
docker run --rm -i advent-day10-kotlin --part 2 < .private/inputs/10.txt
```

FROM eclipse-temurin:21-jdk-jammy AS build
WORKDIR /build
RUN apt-get update && apt-get install -y --no-install-recommends curl unzip && rm -rf /var/lib/apt/lists/*
RUN curl -fsSL --retry 3 https://github.com/JetBrains/kotlin/releases/download/v2.2.21/kotlin-compiler-2.2.21.zip -o compiler.zip \
    && echo 'a623871f1cd9c938946948b70ef9170879f0758043885bbd30c32f024e511714  compiler.zip' | sha256sum -c - \
    && unzip -q compiler.zip
COPY days/04/manual/src/Day04.kt ./Day04.kt
RUN kotlinc/bin/kotlinc Day04.kt -include-runtime -d day04.jar

FROM eclipse-temurin:21-jre-jammy
WORKDIR /app
COPY --from=build /build/day04.jar ./day04.jar
COPY days/04/manual/run.sh ./run.sh
COPY days/04/manual/tests/ ./tests/
RUN sh tests/smoke.sh
USER 65532:65532
ENTRYPOINT ["sh", "/app/run.sh"]

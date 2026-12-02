FROM eclipse-temurin:21-jdk-jammy AS build
WORKDIR /build
RUN apt-get update && apt-get install -y --no-install-recommends curl unzip && rm -rf /var/lib/apt/lists/*
RUN curl -fsSL --retry 3 https://github.com/JetBrains/kotlin/releases/download/v2.2.21/kotlin-compiler-2.2.21.zip -o compiler.zip \
    && echo 'a623871f1cd9c938946948b70ef9170879f0758043885bbd30c32f024e511714  compiler.zip' | sha256sum -c - \
    && unzip -q compiler.zip
COPY days/02/manual/src/Day02.kt ./Day02.kt
RUN kotlinc/bin/kotlinc Day02.kt -include-runtime -d day02.jar

FROM eclipse-temurin:21-jre-jammy
WORKDIR /app
COPY --from=build /build/day02.jar ./day02.jar
COPY days/02/manual/run.sh ./run.sh
COPY days/02/manual/tests/ ./tests/
RUN sh tests/smoke.sh
USER 65532:65532
ENTRYPOINT ["sh", "/app/run.sh"]

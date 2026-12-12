# syntax=docker/dockerfile:1

# ---------- Stage 1: build ----------
# Full JDK image: needed to compile, but too big (and too much attack surface) to ship.
FROM eclipse-temurin:21-jdk AS build
WORKDIR /workspace

COPY gradlew settings.gradle.kts build.gradle.kts ./
COPY gradle gradle
COPY src src

# The cache mount keeps Gradle's downloads between builds, so a rebuild after a code change
# does not download every dependency again. Tests already ran in CI / locally, so skip them here.
RUN --mount=type=cache,target=/root/.gradle \
    ./gradlew --no-daemon bootJar -x test

# Split the jar into layers: dependencies change rarely, our code changes often.
# Docker then reuses the big dependency layer and only replaces the small application layer.
RUN java -Djarmode=tools -jar build/libs/application.jar extract --layers --destination extracted

# ---------- Stage 2: run ----------
# JRE only: enough to run the app, much smaller than the JDK.
FROM eclipse-temurin:21-jre
WORKDIR /app

# Run as an unprivileged user, not root: if the app were ever compromised, the attacker gets less.
RUN groupadd --system app && useradd --system --gid app --no-create-home app

COPY --from=build /workspace/extracted/dependencies/ ./
COPY --from=build /workspace/extracted/spring-boot-loader/ ./
COPY --from=build /workspace/extracted/snapshot-dependencies/ ./
COPY --from=build /workspace/extracted/application/ ./

USER app
EXPOSE 8080

# Size the heap from the container's memory limit instead of the host's.
ENV JAVA_TOOL_OPTIONS="-XX:MaxRAMPercentage=75"
ENTRYPOINT ["java", "-jar", "application.jar"]

FROM maven:3.9.9-eclipse-temurin-21 AS build

WORKDIR /workspace
COPY prakash/pom.xml ./pom.xml
COPY prakash/src ./src
RUN mvn -B -DskipTests package

FROM eclipse-temurin:21-jre

WORKDIR /app
COPY --from=build /workspace/target/*.jar app.jar

ENV PORT=8080
EXPOSE 8080
USER 10001

ENTRYPOINT ["java", "-jar", "/app/app.jar"]

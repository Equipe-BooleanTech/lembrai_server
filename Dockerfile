FROM maven:3.9.5-amazoncorretto-21 AS build

WORKDIR /lembrai-server
COPY . .
RUN mvn clean package -DskipTests

FROM amazoncorretto:21-alpine-jdk

WORKDIR /lembrai-server

COPY --from=build /lembrai-server/target/*.jar lembrai-server.jar
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "lembrai-server.jar"]
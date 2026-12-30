# Stage 1: Build the application
FROM maven:3.9.6-eclipse-temurin-17-alpine AS build

WORKDIR /APP

COPY pom.xml .
COPY src ./src

RUN mvn clean package -DskipTests

# Stage 2: Deploy to Tomcat
FROM tomcat:10.1.27-jdk17-temurin-focal

COPY --from=build /APP/target/*.war /usr/local/tomcat/webapps/app.war

EXPOSE 8080

CMD ["catalina.sh", "run"]
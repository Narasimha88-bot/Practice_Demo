FROM maven:3.9.6-eclipse-temurin-21-alpine AS build
WORKDIR /APP
COPY pom.xml . && ./src /src
RUN mvn clean package -DskipTests
FROM tomcat:10.1.27-jdk17-temurin-focal
COPY --from=Build /APP/target/*.war /usr/local/tomcat/webapps/app.war
EXPOSE 8080
CMD ["catalina.sh","run"]
FROM tomcat:10.1-jre21-temurin-jammy
WORKDIR /usr/tomcat/webapps
COPY target/*.war ./app.war
EXPOSE 8080
CMD ["catalina.sh", "run"]

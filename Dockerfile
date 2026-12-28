FROM tomcat:10.1-jre21-temurin-jammy
WORKDIR /usr/local/tomcat/webapps
COPY target/demo-webapp.war /usr/local/tomcat/webapps/app.war
EXPOSE 8080
CMD ["catalina.sh", "run"]

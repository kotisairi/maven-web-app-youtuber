FROM maven:3.9-eclipse-temurin-17 AS build
LABEL maintainer address "koti@gmail.com"
WORKDIR /app123
COPY . .
RUN mvn clean package
FROM tomcat
LABEL maintainer address "koteswarao"
COPY --from=build /app123/target/*.war /usr/local/tomcat/webapps/
CMD ["catalina.sh","run"]
EXPOSE 8080

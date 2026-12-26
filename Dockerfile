# FROM eclipse-temurin:17-jdk-alpine
    
# EXPOSE 8080

# RUN ls 

# ENV APP_HOME /usr/src/app

# COPY app/*.jar $APP_HOME/app.jar

# WORKDIR $APP_HOME

# CMD ["java", "-jar", "app.jar"]


FROM eclipse-temurin:17-jre-alpine

EXPOSE 8080

ENV APP_HOME=/usr/src/app

WORKDIR $APP_HOME

COPY target/*.jar app.jar

CMD ["java", "-jar", "app.jar"]


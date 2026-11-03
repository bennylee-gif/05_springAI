FROM eclipse-temurin:21-jdk

# mkdir /app && cd /app
WORKDIR /app
COPY . .
RUN chmod +x gradlew && ./gradlew bootJar --no-daemon
EXPOSE 8080
ENTRYPOINT ["java","-jar","build/libs/wonit-0.0.1-SNAPSHOT.jar"]
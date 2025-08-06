


# Étape 1 : Build
FROM maven:3.8.5-eclipse-temurin-17 as builder
WORKDIR /app
COPY . .
#RUN mvn clean package -DskipTests

# Étape 2 : Run
FROM eclipse-temurin:17-jdk
COPY --from=builder /app/target/*.jar app.jar
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]
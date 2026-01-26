# ---- Base image ----
FROM eclipse-temurin:17-jdk-jammy

# ---- App directory ----
WORKDIR /app

# ---- Copy JAR ----
# Maven build ke baad JAR target/ me hota hai
COPY target/*.jar app.jar

# ---- Expose port ----
# Spring Boot default port
EXPOSE 8080

# ---- Run application ----
ENTRYPOINT ["java", "-jar", "app.jar"]

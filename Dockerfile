# Use official OpenJDK image
FROM eclipse-temurin:21-jdk-alpine

# Install bash for Gradle wrapper (required on Alpine)
RUN apk add --no-cache bash

# Set working directory
WORKDIR /app

# Copy Gradle files first for better caching
COPY gradlew .
COPY build.gradle .
COPY settings.gradle .
COPY gradle/wrapper/gradle-wrapper.jar gradle/wrapper/
COPY gradle/wrapper/gradle-wrapper.properties gradle/wrapper/

# Copy source code
COPY src ./src

# Copy the myApp directory that contains your static images
COPY myApp ./myApp

# Give Gradle wrapper execute permission
RUN chmod +x ./gradlew

# Build the project
RUN ./gradlew build -x test --no-daemon

# Run the JAR - FIXED: Use the correct project name
CMD ["java", "-jar", "build/libs/product-web-api-0.0.1-SNAPSHOT.jar"]
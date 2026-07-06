# Production Dockerfile for Shopizer
# Uses pre-built JAR with Eclipse Temurin JRE 11 Alpine for minimal image size
FROM eclipse-temurin:11-jre-alpine

LABEL maintainer="Shopizer Dockerization"

# Create app and data directories
RUN mkdir -p /opt/app /data

WORKDIR /opt/app

# Copy the pre-built Spring Boot JAR
COPY sm-shop/target/shopizer.jar /opt/app/shopizer.jar

# Copy the H2 seed database for initial data
COPY sm-shop/SALESMANAGER.h2.db /data/SALESMANAGER.h2.db

# Volume for persistent H2 database storage
VOLUME /data

# Expose the application port
EXPOSE 8080

# Spring profile
ENV SPRING_PROFILES_ACTIVE=default

# Start the application
ENTRYPOINT ["java", "-jar", "/opt/app/shopizer.jar"]
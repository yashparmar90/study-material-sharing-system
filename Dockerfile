# Multi-stage build for Java web application
FROM maven:3.8.6-openjdk-11 AS build

# Set working directory
WORKDIR /app

# Copy pom.xml and download dependencies
COPY pom.xml .
RUN mvn dependency:go-offline -B

# Copy source code
COPY src ./src

# Build the WAR file
RUN mvn clean package -DskipTests

# Production stage
FROM tomcat:9.0-jdk11-openjdk-slim

# Remove default Tomcat applications
RUN rm -rf /usr/local/tomcat/webapps/*

# Copy the WAR file from build stage
COPY --from=build /app/target/*.war /usr/local/tomcat/webapps/ROOT.war

# Create directory for uploaded files
RUN mkdir -p /usr/local/tomcat/uploads && \
    chmod 777 /usr/local/tomcat/uploads

# Expose port
EXPOSE 8080

# Set environment variables (will be overridden by Render)
ENV DB_HOST=localhost
ENV DB_PORT=3306
ENV DB_NAME=study_material_db
ENV DB_USER=root
ENV DB_PASSWORD=

# Start Tomcat
CMD ["catalina.sh", "run"]

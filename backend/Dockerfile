# Stage 1: Build the application
# FROM defines a base for the image
FROM eclipse-temurin:21-jdk AS build

# WORKDIR sets the working directory
WORKDIR /app

COPY .mvn/ .mvn/
COPY mvnw pom.xml ./

RUN chmod +x mvnw
RUN ./mvnw dependency:go-offline

# COPY copies new files or directoryes from <src> and
# adds them to the filesystem of the container at the path <dest>
COPY src/ src/

RUN ./mvnw clean package -DskipTests


# Stage 2: Run the application
FROM eclipse-temurin:21-jre

WORKDIR /app

COPY --from=build /app/target/*.jar app.jar

# EXPOSE documents the port the application is using
EXPOSE 8080

# ENTRYPOINT says that these commands will run when the container starts up
ENTRYPOINT ["java", "-jar", "app.jar"]
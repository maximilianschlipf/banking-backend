## Build stage: Maven + JDK 21
FROM maven:3.9-eclipse-temurin-21 AS build
WORKDIR /app

# Copy sources and build
COPY . .
RUN mvn -U -B -DskipTests clean install
RUN mvn -U -B -DskipTests -f BankingAppServer package

## Runtime stage: JRE 21 only
FROM eclipse-temurin:21-jre
WORKDIR /app

# Copy fat jar from build stage
COPY --from=build /app/BankingAppServer/target/SimplyTest-BankingServer.jar /app/SimplyTest-BankingServer.jar

EXPOSE 5005

# Use JSON form for proper signal handling
ENTRYPOINT ["java","-jar","/app/SimplyTest-BankingServer.jar"]

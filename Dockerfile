FROM eclipse-temurin:21-jdk AS build
WORKDIR /app

COPY Fibonacci.java .
RUN javac Fibonacci.java

FROM eclipse-temurin:21-jre-alpine
WORKDIR /app

COPY --from=build /app/Fibonacci.class .
CMD ["java", "Fibonacci"]
# Image de base Java 17 Alpine
FROM eclipse-temurin:17-jdk-alpine

# Créer un dossier pour l'application
WORKDIR /app

# Copier le JAR exécutable correct
COPY target/timesheet-devops-1.0.jar /app/timesheet.jar

# Exposer le port de l'application
EXPOSE 8081

# Commande pour lancer l'application
CMD ["java", "-jar", "/app/timesheet.jar"]

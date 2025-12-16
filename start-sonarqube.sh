#!/bin/bash
# Script pour démarrer SonarQube avec Docker

# Vérifie si le conteneur SonarQube existe déjà
if [ $(docker ps -a -f name=sonarqube | grep -wc sonarqube) -eq 0 ]; then
    echo "Création et démarrage du conteneur SonarQube..."
    docker run -d --name sonarqube -p 9000:9000 sonarqube:latest
else
    echo "Le conteneur SonarQube existe déjà. Démarrage..."
    docker start sonarqube
fi


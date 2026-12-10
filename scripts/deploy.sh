#!/bin/bash
# Va à la racine du projet (le dossier parent de scripts/)
cd "$(dirname "$0")/.." || exit 1

# Construit l'image ; en cas d'échec, l'ancien site reste en ligne
docker build -t site . || { echo "Erreur : la construction a échoué"; exit 1; }

# Supprime l'ancien conteneur s'il existe
docker rm -f site > /dev/null 2>&1

# Lance le nouveau conteneur sur le port 8080
docker run -d --name site --restart unless-stopped -p 8080:80 site || { echo "Erreur : le lancement a échoué"; exit 1; }

echo "Déploiement terminé"

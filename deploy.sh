#!/bin/bash


echo "Déploiement du service web n°7..."

# Vérification du dossier logs
if [ ! -d "./logs" ]; then
    mkdir -p ./logs
    echo "Dossier logs créé."
fi

# Vérification des permissions
if [ -w "./logs" ]; then
    echo "Permissions correctes."
else
    echo "Erreur : accès au dossier logs refusé."
    exit 1
fi

# Enregistrement du déploiement
echo "$(date '+%Y-%m-%d %H:%M:%S') - Déploiement effectué" >> ./logs/web.log

echo "Déploiement terminé."

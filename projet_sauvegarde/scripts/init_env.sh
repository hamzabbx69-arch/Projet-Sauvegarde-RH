#!/bin/bash
# init_env.sh - Initialisation de l'environnement

# Création des dossiers si absents
mkdir -p archives logs

# Donner les droits d'exécution à tous les scripts .sh
chmod +x scripts/*.sh

echo "[$(date)] Environnement prêt." | tee -a logs/init.log
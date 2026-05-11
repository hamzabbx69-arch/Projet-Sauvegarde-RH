#!/bin/bash
# generer_donnees_test.sh - Simulation d'un serveur réel

# Créer des dossiers fictifs à sauvegarder
mkdir -p /tmp/test_backup/html
mkdir -p /tmp/test_backup/etc

# Remplir avec des fichiers de test
echo "<h1>Site Agence Web</h1>" > /tmp/test_backup/html/index.html
echo "DB_PASSWORD=secret" > /tmp/test_backup/etc/config.db
echo "Données de test générées dans /tmp/test_backup/"
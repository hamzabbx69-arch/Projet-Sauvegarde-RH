#!/bin/bash
CSV_FILE="config/backup_targets.csv"

# Créer le fichier s'il n'existe pas
touch $CSV_FILE

while true; do
    echo -e "\n--- MENU GESTION DES CIBLES ---"
    echo "1. Ajouter une cible"
    echo "2. Afficher les cibles"
    echo "3. Modifier une cible"
    echo "4. Supprimer une cible"
    echo "5. Quitter"
    read -p "Choix : " choix

    case $choix in
        1) # AJOUT
           read -p "Entrez le chemin absolu du dossier : " dossier
           if [ -d "$dossier" ]; then
               echo "$dossier" >> $CSV_FILE
               echo "Cible ajoutée."
           else
               echo "Erreur : Le dossier n'existe pas."
           fi ;;
        2) # AFFICHAGE
           echo "Liste des cibles :"
           nl -s ") " $CSV_FILE ;;
        3) # MODIFICATION
           nl -s ") " $CSV_FILE
           read -p "Numéro à modifier : " num
           read -p "Nouveau chemin : " nouveau
           if [ -d "$nouveau" ]; then
               sed -i "${num}s|.*|$nouveau|" $CSV_FILE
               echo "Modifié."
           else
               echo "Dossier invalide."
           fi ;;
        4) # SUPPRESSION
           nl -s ") " $CSV_FILE
           read -p "Numéro à supprimer : " num
           sed -i "${num}d" $CSV_FILE
           echo "Supprimé." ;;
        5) break ;;
        *) echo "Choix invalide." ;;
    esac
done
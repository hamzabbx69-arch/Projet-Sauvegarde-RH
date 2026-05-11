#!/bin/bash
# local_backup.sh - Sauvegarde compressée avec MD5

TARGETS_FILE="config/backup_targets.csv"
LOG_FILE="logs/backup.log"
DATE=$(date +%Y%m%d_%H%M%S)

# Vérifier si le fichier des cibles existe
if [ ! -s "$TARGETS_FILE" ]; then
    echo "[$(date)] Erreur: Aucun dossier à sauvegarder dans $TARGETS_FILE" | tee -a $LOG_FILE
    exit 1
fi

while IFS= read -r path || [ -n "$path" ]; do
    if [ -d "$path" ]; then
        # Extraire le nom du dossier pour le nom de l'archive
        folder_name=$(basename "$path")
        archive_name="backup_${folder_name}_${DATE}.tar.gz"
        
        # Création de l'archive
        tar -czf "archives/$archive_name" "$path" 2>>$LOG_FILE
        
        if [ $? -eq 0 ]; then
            # Générer le hash MD5
            md5sum "archives/$archive_name" > "archives/${archive_name}.md5"
            echo "[$(date)] SUCCÈS: $path sauvegardé dans $archive_name" | tee -a $LOG_FILE
        else
            echo "[$(date)] ÉCHEC: Erreur lors de la sauvegarde de $path" | tee -a $LOG_FILE
        fi
    else
        echo "[$(date)] ERREUR: $path n'est pas un dossier valide" | tee -a $LOG_FILE
    fi
done < "$TARGETS_FILE"
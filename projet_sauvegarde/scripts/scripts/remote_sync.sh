#!/bin/bash
# remote_sync.sh - Simulation de transfert distant avec rsync

DEST="/tmp/remote_backup"
LOG_FILE="logs/backup.log"

# Créer le dossier distant s'il n'existe pas
mkdir -p "$DEST"

echo "--- Synchronisation vers le dossier distant ---"
rsync -av archives/ "$DEST/" >> "$LOG_FILE" 2>&1

if [ $? -eq 0 ]; then
    echo "[$(date)] SUCCÈS: Synchronisation terminée vers $DEST" | tee -a "$LOG_FILE"
else
    echo "[$(date)] ÉCHEC: Erreur de synchronisation" | tee -a "$LOG_FILE"
fi
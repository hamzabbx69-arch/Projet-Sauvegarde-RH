#!/bin/bash
# check_integrity.sh - Vérification des hash MD5

LOG_FILE="logs/backup.log"

echo "--- Vérification de l'intégrité des archives ---"
cd archives || exit

# Parcourir tous les fichiers .md5
for md5file in *.md5; do
    [ -f "$md5file" ] || continue
    
    # Vérifier l'archive correspondante
    result=$(md5sum -c "$md5file" 2>/dev/null)
    
    if [ $? -eq 0 ]; then
        echo "[$(date)] OK: $md5file vérifié." | tee -a "../$LOG_FILE"
    else
        echo "[$(date)] CORROMPU: $md5file échoué!" | tee -a "../$LOG_FILE"
    fi
done
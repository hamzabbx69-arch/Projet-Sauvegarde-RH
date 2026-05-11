#!/bin/bash
# main_menu.sh - Interface principale du projet

while true; do
    echo -e "\n==========================================="
    echo "   MENU PRINCIPAL D'ADMINISTRATION (PROJET 1)"
    echo "==========================================="
    echo "1. Générer les données de test"
    echo "2. Gérer les cibles (CRUD)"
    echo "3. Initialiser l'environnement"
    echo "4. Lancer la sauvegarde locale"
    echo "5. Vérifier l'intégrité (MD5)"
    echo "6. Synchroniser vers le distant"
    echo "7. Nettoyer les anciennes archives"
    echo "8. Afficher le Tableau de Bord HTML"
    echo "9. Quitter"
    echo "==========================================="
    read -p "Choix [1-9] : " opt

    case $opt in
        1) bash scripts/generer_donnees_test.sh ;;
        2) bash scripts/manage_targets.sh ;;
        3) bash scripts/init_env.sh ;;
        4) bash scripts/local_backup.sh ;;
        5) bash scripts/scripts/check_integrity.sh ;;
        6) bash scripts/scripts/remote_sync.sh ;;
        7) bash scripts/cleanup.sh ;;
        8) bash scripts/generate_dashboard.sh && echo "Ouvrez archives/rapport_sauvegarde.html" ;;
        9) exit 0 ;;
        *) echo "Choix invalide." ;;
    esac
done
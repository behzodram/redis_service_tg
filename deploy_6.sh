#!/bin/bash
set -e  # Xato bo'lsa darhol to‘xtaydi

# --- CONFIGURATION ---
ROOT_DIR="$(pwd)"    # Repo root
BRANCH="main"

# Folderlar ro'yxati
FOLDERS=(RSTG_bot analyzer_RSTG user_bot_RSTG_1 user_bot_RSTG_2 user_bot_RSTG_3 user_bot_RSTG_4)

# Har bir folder uchun service ishga tushirish
for F in "${FOLDERS[@]}"; do
    SERVICE_FILE="$ROOT_DIR/$F/systemd/$F.service"
    
    if [[ -f "$SERVICE_FILE" ]]; then
        echo "Restarting service: $F"
        sudo systemctl daemon-reload
        sudo systemctl restart "$F.service"
        sudo systemctl enable "$F.service"
        sudo systemctl status "$F.service" --no-pager
    else
        echo "Service file not found: $SERVICE_FILE"
    fi
done

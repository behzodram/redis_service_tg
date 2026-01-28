#!/bin/bash
set -e  # Xato bo'lsa darhol to‘xtaydi

ROOT_DIR="$(pwd)"
FOLDERS=(RSTG_bot analyzer_RSTG user_bot_RSTG_1 user_bot_RSTG_2 user_bot_RSTG_3 user_bot_RSTG_4)

for F in "${FOLDERS[@]}"; do
    BOT_DIR="$ROOT_DIR/$F"
    VENV_DIR="$BOT_DIR/venv"
    MAIN_PY="$BOT_DIR/app/main.py"

    # Agar main.py mavjud bo'lsa davom et
    if [[ -f "$MAIN_PY" ]]; then

        # Venv yo'q bo'lsa yaratish
        if [[ ! -d "$VENV_DIR" ]]; then
            echo "Creating venv for $F ..."
            python3 -m venv "$VENV_DIR"
        fi

        # Activate va main.py ishga tushirish
        echo "Activating venv and running main.py for $F"
        source "$VENV_DIR/bin/activate"
        python "$MAIN_PY"
        deactivate
        echo "----------------------------------------"

    else
        echo "Skipping $F - main.py not found"
    fi
done

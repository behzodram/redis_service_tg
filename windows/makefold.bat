@echo off
setlocal

REM 1) .bat turgan papka (windows)
set SCRIPT_DIR=%~dp0

REM 2) Nusxa olinadigan fayl
set SOURCE_FILE=%SCRIPT_DIR%universal_make.bat
set SUORCE_MAIN=%SCRIPT_DIR%main.py

REM 3) Parent (asosiy) papkaga chiqamiz
cd /d "%SCRIPT_DIR%.."
set ROOT=%CD%

REM 4) Kerakli folderlar
set FOLDERS=user_bot_RSTG_1 user_bot_RSTG_2 user_bot_RSTG_3 user_bot_RSTG_4 analyzer_RSTG RSTG_bot

REM 5) Folder yaratish + nusxa olish
for %%F in (%FOLDERS%) do (
    if not exist "%ROOT%\%%F\" (
        mkdir "%ROOT%\%%F"
        echo Created folder: %%F
    ) else (
        echo Folder exists: %%F
    )

    copy /Y "%SOURCE_FILE%" "%ROOT%\%%F\" >nul
    echo Copied universal_make.bat → %%F
    
    cd /d "%ROOT%\%%F\"
    call "universal_make.bat"
    cd /d "%ROOT%"

    echo Executed universal_make.bat in %%F
    echo.

)

REM 6) Qaytib windows papkaga
cd /d "%SCRIPT_DIR%"

endlocal
pause

@REM cd /d %~dp0

@REM REM Joriy papka nomi
@REM for %%I in ("%~dp0.") do set PROJECT_NAME=%%~nxI

@REM REM Tashqi (parent) papka nomi
@REM for %%I in ("%~dp0..") do set PARENT_NAME=%%~nxI

@REM echo Loyiha nomi      : %PROJECT_NAME%
@REM echo Tashqi papka nomi: %PARENT_NAME%

@REM REM Boshqa fayllar
@REM (   echo make.bat
@REM     echo __pycache__/
@REM     echo *.pyc
@REM     echo venv/
@REM     echo config.py
@REM     echo run.bat ) > .gitignore

@REM REM deploy_6.sh faylini yaratish
@REM >deploy_6.sh echo #!/bin/bash
@REM >>deploy_6.sh echo set -e  ^# Xato bo‘lsa darhol to‘xtaydi
@REM >>deploy_6.sh echo.
@REM >>deploy_6.sh echo # --- CONFIGURATION ---
@REM >>deploy_6.sh echo # Bot nomi (repo nomi bilan bir xil bo‘lsa yaxshi)
@REM >>deploy_6.sh echo SERVICE_NAME="%PROJECT_NAME%"  ^# Bu botning systemd service nomi
@REM >>deploy_6.sh echo APP_DIR="$(pwd)"  ^# Script ishlayotgan papka = repo root
@REM >>deploy_6.sh echo BRANCH="main"  ^# Git branch
@REM >>deploy_6.sh echo PYTHON="$APP_DIR/venv/bin/python"  ^# Virtualenv python
@REM >>deploy_6.sh echo.
@REM >>deploy_6.sh echo # --- Virtualenv yaratish (agar mavjud bo'lmasa) ---
@REM >>deploy_6.sh echo if [ ! -d "$APP_DIR/venv" ]; then
@REM >>deploy_6.sh echo     echo "🌿 Virtualenv topilmadi, yaratilmoqda..."
@REM >>deploy_6.sh echo     python3 -m venv "$APP_DIR/venv"
@REM >>deploy_6.sh echo fi
@REM >>deploy_6.sh echo.
@REM >>deploy_6.sh echo # --- deploy_6 START ---
@REM >>deploy_6.sh echo echo "🚀 deploy_6 boshlanmoqda: $SERVICE_NAME"
@REM >>deploy_6.sh echo echo "📁 Papka: $APP_DIR"
@REM >>deploy_6.sh echo echo "🌿 Branch: $BRANCH"
@REM >>deploy_6.sh echo.
@REM >>deploy_6.sh echo # 1️⃣ Git pull
@REM >>deploy_6.sh echo echo "📥 Git pull..."
@REM >>deploy_6.sh echo git fetch origin "$BRANCH"
@REM >>deploy_6.sh echo git reset --hard "origin/$BRANCH"
@REM >>deploy_6.sh echo.
@REM >>deploy_6.sh echo # 2️⃣ Dependency tekshirish
@REM >>deploy_6.sh echo echo "📦 Dependency tekshirilmoqda..."
@REM >>deploy_6.sh echo if [ -f "$APP_DIR/requirements.txt" ]; then
@REM >>deploy_6.sh echo     "$PYTHON" -m pip install -r "$APP_DIR/requirements.txt"
@REM >>deploy_6.sh echo fi
@REM >>deploy_6.sh echo.
@REM >>deploy_6.sh echo # 3️⃣ systemd service yangilash
@REM >>deploy_6.sh echo echo "⚙️ systemd service yangilanmoqda..."
@REM >>deploy_6.sh echo if [ -f "$APP_DIR/systemd/$SERVICE_NAME.service" ]; then
@REM >>deploy_6.sh echo     sudo cp "$APP_DIR/systemd/$SERVICE_NAME.service" /etc/systemd/system/
@REM >>deploy_6.sh echo     sudo systemctl daemon-reload
@REM >>deploy_6.sh echo     sudo systemctl enable "$SERVICE_NAME"
@REM >>deploy_6.sh echo     sudo systemctl restart "$SERVICE_NAME"
@REM >>deploy_6.sh echo else
@REM >>deploy_6.sh echo     echo "❌ $SERVICE_NAME.service topilmadi systemd papkada!"
@REM >>deploy_6.sh echo     exit 1
@REM >>deploy_6.sh echo fi
@REM >>deploy_6.sh echo.
@REM >>deploy_6.sh echo echo "✅ deploy_6 tugadi: $SERVICE_NAME"

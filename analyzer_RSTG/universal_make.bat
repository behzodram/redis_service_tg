@echo off
REM make.bat - fayl va papkalarni yaratadi

REM Papkalarni yaratish
mkdir app
mkdir systemd

cd /d %~dp0

REM Joriy papka nomi
for %%I in ("%~dp0.") do set PROJECT_NAME=%%~nxI

REM Tashqi (parent) papka nomi
for %%I in ("%~dp0..") do set PARENT_NAME=%%~nxI

echo Loyiha nomi      : %PROJECT_NAME%
echo Tashqi papka nomi: %PARENT_NAME%

REM app papkasi ichidagi fayllarni yaratish
echo BOT_TOKEN = "%PROJECT_NAME%" > app\config.py

echo.> app\main.py

REM systemd papkasi ichidagi faylni yaratish
(   echo [Unit]
    echo Description=%PROJECT_NAME% Telegram Bot
    echo After=network.target
    echo.
    echo [Service]
    echo Type=simple
    echo User=ubuntu
    echo WorkingDirectory=/home/ubuntu/behzod/github/%PARENT_NAME%/%PROJECT_NAME%/app
    echo ExecStart=/home/ubuntu/behzod/github/%PARENT_NAME%/%PROJECT_NAME%/venv/bin/python main.py
    echo Restart=always
    echo.
    echo [Install]
    echo WantedBy=multi-user.target) > systemd\%PROJECT_NAME%.service

REM README.md va requirements.txt fayllarini yaratish
( echo # %PROJECT_NAME% windowsda run berish uchun asosiy folder README amal qilinsin
echo This project was generated automatically.
echo Author: Behzod
) > README.md

echo.> requirements.txt

echo Strukturaviy fayllar va papkalar yaratildi.
pause

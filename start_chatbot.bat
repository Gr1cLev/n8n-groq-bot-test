@echo off
TITLE N8N Chatbot Launcher
CLS

echo ===================================================
echo [ STARTING N8N CHATBOT SYSTEM ]
echo ===================================================
echo.

:: 1. Cek apakah Docker jalan
docker info >nul 2>&1
IF %ERRORLEVEL% NEQ 0 (
    echo [ ERROR ] Docker Desktop belum jalan!
    echo           Tolong nyalakan Docker Desktop dulu, lalu coba lagi.
    echo.
    pause
    exit
)

:: 2. Jalankan n8n via Docker Compose
echo [ Starting n8n service... ]
cd /d "%~dp0"
docker compose up -d

echo.
echo [ Service Running! ]
echo [ Waiting 5 seconds... ]
timeout /t 5 /nobreak >nul

:: 3. Buka Browser Otomatis
echo [ Opening n8n Dashboard... ]
start "" "http://localhost:5678/workflow"

echo [ Opening Chatbot UI... ]
start "" "%~dp0test_chatbot.html"

echo.
echo ===================================================
echo [ DONE ] JANGAN TUTUP JENDELA INI.
echo          Minimize saja kalau mengganggu.
echo ===================================================
pause

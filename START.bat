@echo off
setlocal
title Red Dragon AI - Local Ollama Launcher
cd /d "%~dp0"

echo.
echo ==========================================
echo       RED DRAGON AI - LOCAL OLLAMA
echo ==========================================
echo.

where node >nul 2>nul
if errorlevel 1 (
  echo ERROR: Node.js is not installed.
  echo Install the Node.js LTS version from https://nodejs.org/
  pause
  exit /b 1
)

where npm >nul 2>nul
if errorlevel 1 (
  echo ERROR: npm was not found. Reinstall Node.js.
  pause
  exit /b 1
)

where ollama >nul 2>nul
if errorlevel 1 (
  echo ERROR: Ollama was not found.
  echo Install Ollama from https://ollama.com/download
  pause
  exit /b 1
)

echo [1/4] Checking Ollama service...
curl.exe -fsS http://127.0.0.1:11434/api/tags >nul 2>nul
if errorlevel 1 (
  echo Starting Ollama...
  start "Ollama Local Server" /min cmd /c "ollama serve"
  timeout /t 5 /nobreak >nul
)

curl.exe -fsS http://127.0.0.1:11434/api/tags >nul 2>nul
if errorlevel 1 (
  echo ERROR: Ollama did not start at http://127.0.0.1:11434
  echo Open Ollama from the Windows Start menu and try again.
  pause
  exit /b 1
)

echo [2/4] Checking Llama 3.2 model...
ollama list | findstr /i "llama3.2" >nul
if errorlevel 1 (
  echo Llama 3.2 is not installed. Downloading it now...
  ollama pull llama3.2:latest
  if errorlevel 1 (
    echo ERROR: Model download failed. Check your internet connection.
    pause
    exit /b 1
  )
) else (
  echo Llama 3.2 is already installed.
)

echo [3/4] Installing project packages...
call npm install
if errorlevel 1 (
  echo ERROR: npm install failed.
  pause
  exit /b 1
)

echo [4/4] Starting Red Dragon AI...
start "Red Dragon AI Server" cmd /k "cd /d ""%~dp0"" && npm run dev"
timeout /t 6 /nobreak >nul
start "" "http://localhost:3000"

echo.
echo Red Dragon AI is starting in your browser.
echo Keep the Red Dragon AI Server window open while using the app.
echo.
pause

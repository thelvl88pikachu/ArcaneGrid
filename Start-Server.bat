@echo off
echo Launching Arcana Grid (this will open a game server window).
docker compose up -d --build
if %errorlevel% neq 0 (
  echo It looks like Docker is not installed or not running.
  echo Please install "Docker Desktop" for Windows, open it, then run this file again.
  pause
) else (
  echo Server is starting. When it's ready, open http://localhost:3000 in your browser.
  pause
)

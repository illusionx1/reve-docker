@echo off
cd /d "%~dp0"
where docker >nul 2>&1
if errorlevel 1 (
  echo Docker was not found. Install Docker Desktop first: https://www.docker.com/products/docker-desktop
  pause
  exit /b 1
)
echo Building and starting Reve's Puzzle (first run downloads about 150 MB)...
docker compose up --build -d
if errorlevel 1 (
  echo.
  echo Something went wrong. Make sure Docker Desktop is open and running, then try again.
  pause
  exit /b 1
)
timeout /t 4 >nul
start "" http://localhost:6080
echo.
echo The game is open in your browser at http://localhost:6080
echo Click inside the game once so the keyboard works. Run stop.bat when finished.
pause

@echo off
cd /d "%~dp0"
docker compose --profile tests run --rm --build tests
echo.
echo Screenshots from the real-window test are in the "screenshots" folder.
pause

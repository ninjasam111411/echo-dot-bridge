@echo off
cd /d "%~dp0"
echo Installing dependencies (one time, needs internet)...
call npm install
echo.
echo Done. Next: double-click alexa-login.bat
pause

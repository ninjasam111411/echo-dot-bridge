@echo off
setlocal
set "FOLDER=%~dp0"
if "%FOLDER:~-1%"=="\" set "FOLDER=%FOLDER:~0,-1%"
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$f='%FOLDER%'; $p=[Environment]::GetEnvironmentVariable('Path','User'); if([string]::IsNullOrEmpty($p)){$p=''}; if(($p -split ';') -notcontains $f){ [Environment]::SetEnvironmentVariable('Path', ($p.TrimEnd(';')+';'+$f), 'User'); Write-Host ('Added to PATH: '+$f) } else { Write-Host ('Already on PATH: '+$f) }"
echo.
echo Done. Open a NEW terminal, then run:  dot-say Hello from the terminal
pause

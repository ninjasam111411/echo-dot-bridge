@echo off
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0dot-vol.ps1" -Percent %*

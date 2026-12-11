@echo off
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0dot-play.ps1" -File %*

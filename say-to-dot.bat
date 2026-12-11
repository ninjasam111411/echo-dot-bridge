@echo off
title Say to Echo Dot
set /p MSG=Type what the Dot should say: 
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0dot-say.ps1" -Message "%MSG%"

@echo off
rem ComSLA - doppio clic per avviare (Windows). Non installa nulla.
title ComSLA
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0strumenti\server.ps1"
if errorlevel 1 pause

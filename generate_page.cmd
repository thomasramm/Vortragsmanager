@echo off
pwsh.exe -NoProfile -File "%~dp0Handbuch-Vorschau.ps1"
if errorlevel 1 pause

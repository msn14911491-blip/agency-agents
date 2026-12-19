@echo off
rem ============================================================
rem  Agency Agents AI Library - Windows Desktop one-click installer
rem  Double-click this file to install to your Desktop
rem ============================================================
chcp 65001 >nul
echo.
echo Starting installer... 
echo.
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0install-windows.ps1"
if errorlevel 1 (
  echo.
  echo Installation failed. Please take a screenshot and ask your instructor.
)
echo.
pause

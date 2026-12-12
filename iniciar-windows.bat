@echo off
chcp 65001 >nul
setlocal
cd /d "%~dp0"
rem ---- Ajustes (edita estas líneas) ----
set MANOS_LOCAL=1
set VOZ_PROVEEDOR=elevenlabs
rem set VOZ_PROVEEDOR=fish
rem set FABRICA_SONIDOS=E:\fabrica\sonidos
set PYTHONUTF8=1
set HYPERFRAMES_NO_TELEMETRY=1
set DO_NOT_TRACK=1
rem Las claves NO van aquí: pégalas en el panel (pantalla de claves) o ponlas como variables de usuario de Windows.
rem --------------------------------------
where python >nul 2>nul || (echo Falta Python 3.11 o mas nuevo: https://www.python.org/downloads/ & pause & exit /b 1)
where node   >nul 2>nul || (echo Falta Node.js 24 LTS: https://nodejs.org/ & pause & exit /b 1)
where ffmpeg >nul 2>nul || (echo Falta ffmpeg: winget install Gyan.FFmpeg & pause & exit /b 1)
set "PATH=%USERPROFILE%\.local\bin;%PATH%"
where claude >nul 2>nul || (echo Falta el CLI de Claude. En PowerShell: irm https://claude.ai/install.ps1 ^| iex & pause & exit /b 1)
start "" http://127.0.0.1:8420
python panel\servidor.py
pause

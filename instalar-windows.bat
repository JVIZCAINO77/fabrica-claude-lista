@echo off
chcp 65001 >nul
setlocal
cd /d "%~dp0"
echo === Instalador de la Fabrica (Windows) ===
where winget >nul 2>nul || (echo Falta winget: actualiza "Instalador de aplicacion" en Microsoft Store. & pause & exit /b 1)

set W=winget install -e --accept-package-agreements --accept-source-agreements
python --version >nul 2>nul || %W% --id Python.Python.3.13
node --version >nul 2>nul || %W% --id OpenJS.NodeJS.LTS
ffmpeg -version >nul 2>nul || %W% --id Gyan.FFmpeg
if not exist "%ProgramFiles%\Google\Chrome\Application\chrome.exe" if not exist "%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe" %W% --id Google.Chrome

rem Lo recien instalado no esta en el PATH de esta ventana: hay que abrir otra.
python --version >nul 2>nul || goto reabrir
npm --version >nul 2>nul || goto reabrir
ffmpeg -version >nul 2>nul || goto reabrir

set "PATH=%USERPROFILE%\.local\bin;%PATH%"
call claude --version >nul 2>nul || powershell -NoProfile -ExecutionPolicy Bypass -Command "irm https://claude.ai/install.ps1 | iex"
python -m pip install --quiet numpy

echo.
echo Listo. Falta solo esto, una vez:
echo  1. Escribe  claude  en una ventana nueva e inicia sesion con tu cuenta.
echo  2. Opcional: la biblioteca de sonido (7 GB), ver LEEME-WINDOWS.md.
echo.
set /p R=Arrancar la fabrica ahora? (S/N): 
if /i "%R%"=="S" call iniciar-windows.bat
exit /b 0

:reabrir
echo.
echo Se instalo lo que faltaba. Cierra esta ventana, abre una nueva y ejecuta instalar-windows.bat otra vez para terminar.
pause
exit /b 0

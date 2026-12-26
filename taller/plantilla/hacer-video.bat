@echo off
rem Convierte index.html en un video. Déjalo en la misma carpeta que index.html y ábrelo con doble clic.
setlocal EnableExtensions DisableDelayedExpansion
chcp 65001 >nul
title Hacer el video
cd /d "%~dp0"
set "HF=hyperframes@0.10.75"
set "HYPERFRAMES_NO_TELEMETRY=1"
echo.
echo  Revisando index.html...
call npx -y %HF% check > revision.txt 2>&1
if errorlevel 1 (echo  El revisor encontró detalles. Quedaron en revision.txt: puedes pasárselos a la IA. Igual intento hacer el video.) else echo  Sin errores.
set /a n=1
:libre
if exist "video-%n%.mp4" (
  set /a n+=1
  goto :libre
)
echo.
echo  Tomando las fotos. Un video de 20 segundos suele tardar menos de un minuto.
call npx -y %HF% render --quiet -o "video-%n%.mp4" > mensajes.txt 2>&1
if not exist "video-%n%.mp4" (
  type mensajes.txt
  echo.
  echo  El video no salió. Copia el mensaje de arriba y pásaselo a la IA.
  if not defined TALLER_AUTO pause
  exit /b 1
)
echo.
echo  Listo: video-%n%.mp4
if defined TALLER_AUTO exit /b 0
start "" "video-%n%.mp4"
pause

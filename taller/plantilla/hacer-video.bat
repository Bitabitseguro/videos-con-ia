@echo off
rem Convierte index.html en un video. Déjalo en la misma carpeta que index.html y ábrelo con doble clic.
rem Si en la carpeta hay un audio llamado voz (wav, m4a o mp3), se lo pone al video desde el segundo cero.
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
set "VOZ="
for %%e in (mp3 m4a wav) do if exist "voz.%%e" set "VOZ=voz.%%e"
if not defined VOZ goto :fin
set "MEZCLA=[1:a]apad[a]"
ffprobe -v error -select_streams a -show_entries stream=index -of csv=p=0 "video-%n%.mp4" | findstr . >nul && set "MEZCLA=[1:a]apad[v];[0:a][v]amix=inputs=2:duration=first:normalize=0[a]"
echo.
echo  Pegando %VOZ% al video...
ffmpeg -y -v error -i "video-%n%.mp4" -i "%VOZ%" -filter_complex "%MEZCLA%" -map 0:v -map "[a]" -c:v copy -c:a aac -b:a 192k -shortest "con-voz.mp4" > mensajes.txt 2>&1
if errorlevel 1 (
  type mensajes.txt
  echo  No pude pegar la voz. El video quedó sin ella.
) else move /y "con-voz.mp4" "video-%n%.mp4" >nul
:fin
echo.
echo  Listo: video-%n%.mp4
if defined TALLER_AUTO exit /b 0
start "" "video-%n%.mp4"
pause

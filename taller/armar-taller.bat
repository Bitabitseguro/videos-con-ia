@echo off
rem Taller de videos con IA - Bit a Bit Seguro. Puedes leer este archivo completo con el Bloc de notas.
rem Que hace: 1) instala Node.js y FFmpeg con winget, solo si faltan; 2) crea la carpeta de tu video; 3) hace un video de prueba.
rem No borra nada, no pide claves y no necesita que lo abras como administrador.
setlocal EnableExtensions DisableDelayedExpansion
chcp 65001 >nul
title Taller de videos con IA
cd /d "%~dp0"
set "HF=hyperframes@0.10.75"
set "HYPERFRAMES_NO_TELEMETRY=1"
if not exist "ejemplo\index.html" (
  echo.
  echo  Falta la carpeta "ejemplo". Primero extrae el ZIP completo y abre este archivo desde la carpeta extraída.
  goto :mal
)
echo.
echo  TALLER DE VIDEOS CON IA
echo  Voy a instalar lo que falte, crear la carpeta de tu video y hacer un video de prueba.
echo  Se necesita internet. La primera vez puede tardar varios minutos.
echo.
if not defined TALLER_AUTO pause

echo.
echo  [1 de 4] Node.js, el motor
call :ruta
call :node
if errorlevel 1 (
  call :instala OpenJS.NodeJS.LTS "https://nodejs.org/es/download" || goto :mal
  call :node
)
if errorlevel 1 (
  echo  Node.js quedó instalado, pero esta ventana no lo encuentra o es anterior a la versión 22.19.
  echo  Reinicia el computador y vuelve a abrir este archivo.
  goto :mal
)
echo  Listo.

echo.
echo  [2 de 4] FFmpeg, el pegamento
where ffmpeg >nul 2>nul
if errorlevel 1 (
  call :instala Gyan.FFmpeg "https://ffmpeg.org/download.html" || goto :mal
  where ffmpeg >nul 2>nul
)
if errorlevel 1 (
  echo  FFmpeg quedó instalado, pero esta ventana no lo encuentra. Reinicia el computador y vuelve a abrir este archivo.
  goto :mal
)
echo  Listo.

echo.
echo  [3 de 4] La carpeta de tu video
:nombre
set "VIDEO_NOMBRE="
if defined TALLER_AUTO (set "VIDEO_NOMBRE=mi-video") else set /p "VIDEO_NOMBRE= Escribe un nombre sin espacios, o pulsa Enter para usar mi-video: "
if not defined VIDEO_NOMBRE set "VIDEO_NOMBRE=mi-video"
set VIDEO_NOMBRE | findstr /r /i /x "VIDEO_NOMBRE=[a-z0-9][a-z0-9-]*" >nul
if errorlevel 1 (
  echo  Usa solo letras sin tilde, números y guiones.
  goto :nombre
)
if exist "%VIDEO_NOMBRE%\" (
  echo  Esa carpeta ya existe, y no la voy a tocar.
  if defined TALLER_AUTO goto :mal
  goto :nombre
)
call npx -y %HF% init "%VIDEO_NOMBRE%" --non-interactive --skip-skills --resolution=portrait > mensajes.txt 2>&1
if not exist "%VIDEO_NOMBRE%\index.html" (
  type mensajes.txt
  echo  No se pudo crear la carpeta. Revisa tu conexión y vuelve a intentarlo.
  goto :mal
)
copy /y "plantilla\hacer-video.bat" "%VIDEO_NOMBRE%\" >nul
copy /y "pedidos\papel.txt" "%VIDEO_NOMBRE%\pedido.txt" >nul
copy /y "referencia.jpg" "%VIDEO_NOMBRE%\" >nul
echo  Listo: %VIDEO_NOMBRE%

echo.
echo  [4 de 4] El video de prueba
echo  La primera vez descarga un navegador para tomar las fotos, y puede tardar unos minutos. Espera aquí.
del "prueba-del-taller.mp4" >nul 2>nul
pushd ejemplo
call npx -y %HF% render --quiet -o "..\prueba-del-taller.mp4" >> ..\mensajes.txt 2>&1
popd
if not exist "prueba-del-taller.mp4" (
  type mensajes.txt
  echo.
  echo  El video de prueba no salió. Copia el mensaje de arriba y déjalo en los comentarios del video.
  goto :mal
)
echo.
echo  TALLER ARMADO. Si ves al oso panadero, todo funciona.
echo  Ahora abre la carpeta %VIDEO_NOMBRE% y sigue el archivo LEEME.txt.
if not defined TALLER_AUTO (
  start "" "prueba-del-taller.mp4"
  start "" "%VIDEO_NOMBRE%"
  pause
)
exit /b 0

:mal
echo.
if not defined TALLER_AUTO pause
exit /b 1

rem Vuelve a leer dónde están los programas, para no tener que cerrar la ventana
:ruta
for /f "usebackq delims=" %%p in (`powershell -NoProfile -Command "[Environment]::GetEnvironmentVariable('Path','Machine')+';'+[Environment]::GetEnvironmentVariable('Path','User')"`) do set "PATH=%PATH%;%%p"
exit /b 0

rem Sale con 0 si hay Node.js 22.19 o más nuevo
:node
where node >nul 2>nul || exit /b 1
node -e "const [a,b]=process.versions.node.split('.').map(Number);process.exit(a>22||(a===22&&b>=19)?0:1)"
exit /b %errorlevel%

:instala
where winget >nul 2>nul
if errorlevel 1 (
  echo  Este Windows no tiene winget, el instalador de Microsoft. Instala la pieza desde su página oficial y vuelve a abrir este archivo:
  echo  %~2
  if not defined TALLER_AUTO start "" "%~2"
  exit /b 1
)
echo  Falta. La instalo con winget desde su fuente oficial. Si te pide aceptar unas condiciones, léelas y responde aquí.
if defined TALLER_AUTO (winget install --id %1 -e --source winget --accept-package-agreements --accept-source-agreements --disable-interactivity) else winget install --id %1 -e --source winget
call :ruta
exit /b 0

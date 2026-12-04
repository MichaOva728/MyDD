@echo off
rem Instala MyDD.apk en un telefono Android conectado por USB (con "Depuracion USB" activada).
rem Requiere adb (Android Platform-Tools).
where adb >nul 2>nul
if errorlevel 1 (
  echo No se encontro adb. Instala "Android SDK Platform-Tools" o copia MyDD.apk al telefono y abrelo.
  pause & exit /b 1
)
if not exist MyDD.apk (
  echo No se encontro MyDD.apk en esta carpeta. Ejecuta primero construir_apk.bat
  pause & exit /b 1
)
adb install -r MyDD.apk
if errorlevel 1 (echo Fallo la instalacion.) else (echo MyDD instalado en el telefono.)
pause

@echo off
setlocal
echo [1/3] Sincronizando index.html...
if exist "..\MyDD\index.html" (py sincronizar_index.py)
echo [2/3] Compilando el APK (la primera vez descarga dependencias)...
if exist gradlew.bat (call gradlew.bat assembleRelease) else (call gradle assembleRelease)
if errorlevel 1 goto error
echo [3/3] Copiando el resultado...
copy /y app\build\outputs\apk\release\app-release.apk MyDD.apk >nul
echo.
echo Listo. Tu APK esta en: %cd%\MyDD.apk
goto fin
:error
echo.
echo Fallo la compilacion. Revisa LEEME_ANDROID.txt (requisitos: JDK 17 y Android SDK).
:fin
pause

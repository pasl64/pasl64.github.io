@echo off
setlocal
cd /d "%~dp0"
echo ===========================================
echo Sitio web editable desde Excel
echo ===========================================
where python >nul 2>nul
if errorlevel 1 (
  echo No se encontro Python. Instala Python y habilita "Add Python to PATH".
  pause
  exit /b 1
)
echo Instalando o verificando dependencias...
python -m pip install -r requirements.txt
if errorlevel 1 (
  echo Error instalando dependencias.
  pause
  exit /b 1
)
echo.
echo Abriendo el servidor en http://127.0.0.1:5000
echo Para detenerlo, pulsa Ctrl+C en esta ventana.
python app.py
pause

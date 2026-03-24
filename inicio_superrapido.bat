@echo off
chcp 65001 >nul
set PORT=3000
set URL=http://localhost:%PORT%/ux-flow-generator.html

echo.
echo  ██████╗ ██╗      ██████╗ ██╗    ██╗███████╗ ██████╗ ██████╗  ██████╗ ███████╗
echo  ██╔══██╗██║     ██╔═══██╗██║    ██║██╔════╝██╔═══██╗██╔══██╗██╔════╝ ██╔════╝
echo  ██████╔╝██║     ██║   ██║██║ █╗ ██║█████╗  ██║   ██║██████╔╝██║  ███╗█████╗
echo  ██╔══██╗██║     ██║   ██║██║███╗██║██╔══╝  ██║   ██║██╔══██╗██║   ██║██╔══╝
echo  ██║  ██║███████╗╚██████╔╝╚███╔███╔╝██║     ╚██████╔╝██║  ██║╚██████╔╝███████╗
echo  ╚═╝  ╚═╝╚══════╝ ╚═════╝  ╚══╝╚══╝ ╚═╝      ╚═════╝ ╚═╝  ╚═╝ ╚═════╝ ╚══════╝
echo.
echo  FlowForge - Inicio Superrapido
echo  ================================
echo  Puerto : %PORT%
echo  URL    : %URL%
echo.

:: Verificar que Python esta disponible
python --version >nul 2>&1
if errorlevel 1 (
    echo  [ERROR] Python no encontrado. Instala Python desde https://python.org
    pause
    exit /b 1
)

:: Abrir el navegador tras 1 segundo (en paralelo con el servidor)
start "" cmd /c "timeout /t 1 >nul && start %URL%"

:: Iniciar servidor HTTP con Python
echo  [OK] Servidor iniciado en %URL%
echo  [OK] Abriendo navegador...
echo.
echo  Presiona Ctrl+C para detener el servidor.
echo.
python -m http.server %PORT% --bind 127.0.0.1

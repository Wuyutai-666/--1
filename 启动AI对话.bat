@echo off
setlocal
chcp 65001 >nul
set PYTHONUTF8=1
cd /d "%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\start_ai_backend.ps1"
if errorlevel 2 (
    echo.
    echo Model is not available for the current SiliconFlow account.
    echo Check MODEL_NAME and account permissions in .env.
    pause
    exit /b 2
)
if errorlevel 1 (
    echo.
    echo SiliconFlow is unavailable. Check the network and API key in .env.
    pause
    exit /b 1
)
echo.
echo Starting AI chat. Type quit or exit to leave.
set "PYTHON=%~dp0venv\Scripts\python.exe"
if not exist "%PYTHON%" set "PYTHON=python"
"%PYTHON%" nl2sql.py
echo.
pause
endlocal

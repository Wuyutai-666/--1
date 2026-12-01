@echo off
setlocal
cd /d "%~dp0"
echo Starting FanDian web backend...
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\start_backend.ps1"
echo.
echo Checking SiliconFlow AI model...
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\start_ai_backend.ps1"
set AI_CODE=%errorlevel%
echo.
if %AI_CODE% neq 0 (
    echo AI model is not ready. Check .env and the SiliconFlow account.
    echo Web backend is still available.
) else (
    echo Web backend and SiliconFlow AI model are ready.
)
start "" "http://127.0.0.1:18080/"
echo URL: http://127.0.0.1:18080/
pause
endlocal

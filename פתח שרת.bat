@echo off
chcp 65001 >nul
title האם החתול חי או מת - שרת מקומי

echo.
echo  ╔══════════════════════════════════════╗
echo  ║   פותח שרת מקומי על פורט 8080...    ║
echo  ╚══════════════════════════════════════╝
echo.

:: Open browser after short delay
start "" cmd /c "timeout /t 1 >nul && start http://localhost:8080"

:: Start Python server
python -m http.server 8080

pause

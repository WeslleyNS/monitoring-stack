@echo off
title Status da Stack de Monitoramento
color 0B
echo.
echo  ==========================================
echo    Status dos Containers
echo  ==========================================
echo.

cd /d "%~dp0"
docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"

echo.
pause

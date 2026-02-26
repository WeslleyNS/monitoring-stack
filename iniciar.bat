@echo off
title Iniciando Stack de Monitoramento...
color 0A
echo.
echo  ==========================================
echo    Iniciando Stack de Monitoramento
echo    Zabbix + VictoriaMetrics + Grafana
echo  ==========================================
echo.

cd /d "%~dp0"

echo [1/2] Subindo containers...
docker compose up -d

echo.
echo [2/2] Aguardando inicializacao (15s)...
timeout /t 15 /nobreak >nul

echo.
echo  ==========================================
echo    Stack iniciada!
echo.
echo    Zabbix Web    : http://localhost:8080
echo    Grafana       : http://localhost:3000
echo    VictoriaMetrics: http://localhost:8428
echo  ==========================================
echo.
pause

@echo off
title Parando Stack de Monitoramento...
color 0C
echo.
echo  ==========================================
echo    Parando Stack de Monitoramento
echo    Zabbix + VictoriaMetrics + Grafana
echo  ==========================================
echo.

cd /d "%~dp0"

echo Parando containers (dados sao preservados)...
docker compose stop

echo.
echo  ==========================================
echo    Stack parada! Todos os dados foram
echo    preservados nos volumes Docker.
echo.
echo    Para iniciar novamente: iniciar.bat
echo  ==========================================
echo.
pause

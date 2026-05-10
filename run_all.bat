@echo off
echo ====================================================
echo   Campus Activity Management System - Quick Start
echo ====================================================

REM 1. Start Backend
echo [*] Starting Backend (Maven Tomcat)...
start "Backend-Server" cmd /k "mvn tomcat7:run"

REM 2. Start Admin Frontend
echo [*] Starting Admin Frontend (Vue)...
cd src\main\webapp\admin
echo [!] If this is your first time, please run 'npm install' first.
start "Admin-Frontend" cmd /k "npm run serve"

echo ====================================================
echo [*] Backend URL: http://localhost:8080/ssml1ro4
echo [*] Admin URL:   http://localhost:8081
echo [*] Student URL: http://localhost:8080/ssml1ro4/front/index.html
echo ====================================================
pause

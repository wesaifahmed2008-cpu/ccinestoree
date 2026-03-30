@echo off
title CineStore - Start All Servers
echo Starting XAMPP phpMyAdmin...
start "" "http://localhost/phpmyadmin"

echo Starting Backend API...
cd backend
start cmd /k "npm run dev"

echo Starting Frontend Vite...
cd ..
timeout /t 5 >nul
npm run dev

echo All servers started!
pause

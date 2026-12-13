@echo off
cd /d "%~dp0"
where py >nul 2>nul
if errorlevel 1 (echo Python 3 with py launcher is required. & pause & exit /b 1)
echo Open http://127.0.0.1:8000/ in Chrome or Edge.
py -m http.server 8000 --bind 127.0.0.1
pause

@echo off
cd /d "%~dp0"
where py >nul 2>&1
if %errorlevel%==0 (
  start "Calgary map" http://localhost:8765/
  py -m http.server 8765
) else (
  start "Calgary map" http://localhost:8765/
  python -m http.server 8765
)
pause

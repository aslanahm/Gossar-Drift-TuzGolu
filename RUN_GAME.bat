@echo off
setlocal
cd /d "%~dp0"
set "PORT=8080"
set "URL=http://127.0.0.1:%PORT%/index.html"

echo Starting Gossar Drift v84.3 Polished on %URL% ...
where python >nul 2>nul
if %errorlevel%==0 (
    start "" /min cmd /c "timeout /t 1 /nobreak >nul & start "" "%URL%""
    python -m http.server %PORT% --bind 127.0.0.1
    goto :eof
)

where py >nul 2>nul
if %errorlevel%==0 (
    start "" /min cmd /c "timeout /t 1 /nobreak >nul & start "" "%URL%""
    py -m http.server %PORT% --bind 127.0.0.1
    goto :eof
)

echo Python not found; opening index.html directly (some audio/fetch features prefer a local server).
start "" "%~dp0index.html"

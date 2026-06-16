@echo off
REM ============================================================
REM  English Practice - local test launcher
REM  Double-click this file to run the app on localhost so that
REM  the microphone (speech recognition) works in your browser.
REM ============================================================
cd /d "%~dp0"

set PORT=8000

REM -- find a Python launcher (python or py) --
set PY=
where python >nul 2>nul && set PY=python
if "%PY%"=="" ( where py >nul 2>nul && set PY=py )

if "%PY%"=="" (
  echo.
  echo [!] Python was not found on this PC.
  echo     Install it from https://www.python.org/downloads/
  echo     ^(tick "Add Python to PATH" during install^), then run this again.
  echo.
  pause
  exit /b 1
)

echo.
echo ============================================================
echo   English Practice
echo   URL : http://localhost:%PORT%/
echo   Tip : use Chrome or Edge; allow microphone access.
echo   Stop: press Ctrl+C in this window, or just close it.
echo ============================================================
echo.

REM -- open the browser, then start the server --
start "" "http://localhost:%PORT%/"
%PY% -m http.server %PORT%

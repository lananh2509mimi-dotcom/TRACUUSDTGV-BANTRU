@echo off
cd /d "%~dp0"
where py >nul 2>nul
if %errorlevel%==0 (
  start "" http://localhost:8765
  py -m http.server 8765
) else (
  where python >nul 2>nul
  if %errorlevel%==0 (
    start "" http://localhost:8765
    python -m http.server 8765
  ) else (
    echo May tinh chua co Python. Cai Python hoac dung mot local server.
    pause
  )
)

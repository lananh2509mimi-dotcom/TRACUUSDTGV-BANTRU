@echo off
title HE THONG TRA CUU GVCN VA BAN TRU
cd /d "%~dp0"

echo DANG KHOI DONG HE THONG...

where py >nul 2>&1
if not errorlevel 1 goto USE_PY

where python >nul 2>&1
if not errorlevel 1 goto USE_PYTHON

echo.
echo MAY TINH CHUA CAI PYTHON!
echo Vui long cai Python truoc khi su dung.
pause
exit

:USE_PY
start "Server tra cuu" cmd /k "py -3 -m http.server 8765"
goto OPEN

:USE_PYTHON
start "Server tra cuu" cmd /k "python -m http.server 8765"

:OPEN
timeout /t 3 /nobreak >nul
start "" "http://127.0.0.1:8765/index.html"
exit

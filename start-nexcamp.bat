@echo off
setlocal
title NEXCAMP Launcher - Dr. PDP Amravati

echo =====================================================================
echo   NEXCAMP -- Dr. Panjabrao Deshmukh Polytechnic, Amravati
echo =====================================================================
echo.

set "ROOT=%~dp0"
set "BACKEND=%ROOT%backend"
set "VENV=%BACKEND%\.venv"
set "VENV_PY=%VENV%\Scripts\python.exe"

set "VENV_OK=0"
if exist "%VENV_PY%" (
    "%VENV_PY%" -c "import fastapi, uvicorn, sqlalchemy, jwt, dotenv, pydantic" >nul 2>&1
    if not errorlevel 1 set "VENV_OK=1"
)

if "%VENV_OK%"=="0" (
    if exist "%VENV%" (
        echo [!] Detected broken or copied Python .venv. Rebuilding for this PC...
        rmdir /s /q "%VENV%"
    ) else (
        echo [*] Creating Python virtual environment...
    )
    python -m venv "%VENV%"
    if errorlevel 1 (
        echo [ERROR] Python not found or failed to create venv. Make sure Python 3.10+ is installed and on PATH.
        pause
        exit /b 1
    )
    echo [*] Installing backend requirements from backend\requirements.txt...
    "%VENV_PY%" -m pip install -r "%BACKEND%\requirements.txt"
    if errorlevel 1 (
        echo [ERROR] Failed to install Python dependencies.
        pause
        exit /b 1
    )
)

if not exist "%ROOT%node_modules" (
    echo [*] Installing frontend npm packages...
    pushd "%ROOT%"
    call npm install
    popd
)

echo [*] Starting FastAPI Backend on http://127.0.0.1:8000 ...
start "NEXCAMP Backend (FastAPI)" /D "%BACKEND%" cmd /k ""%VENV_PY%" -m uvicorn app.main:app --reload --port 8000"

echo [*] Starting Vite Frontend on http://localhost:5173 ...
pushd "%ROOT%"
call npm run dev
popd

endlocal

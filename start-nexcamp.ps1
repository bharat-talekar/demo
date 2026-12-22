Write-Host "Starting NEXCAMP — Dr. Panjabrao Deshmukh Polytechnic, Amravati..." -ForegroundColor Cyan

$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$backendDir = Join-Path $root "backend"
$venvDir = Join-Path $backendDir ".venv"
$venvPython = Join-Path $venvDir "Scripts\python.exe"

$venvOk = $false
if (Test-Path $venvPython) {
    try {
        & $venvPython -c "import fastapi, uvicorn, sqlalchemy, jwt, dotenv, pydantic" 2>$null | Out-Null
        if ($LASTEXITCODE -eq 0) {
            $venvOk = $true
        }
    } catch {
        $venvOk = $false
    }
}

if (-not $venvOk) {
    if (Test-Path $venvDir) {
        Write-Host "Detected broken or copied Python venv (from another machine). Recreating backend\.venv..." -ForegroundColor Yellow
        Remove-Item -Recurse -Force $venvDir
    } else {
        Write-Host "Creating Python virtual environment and installing requirements.txt..." -ForegroundColor Yellow
    }
    python -m venv $venvDir
    & $venvPython -m pip install -r (Join-Path $backendDir "requirements.txt")
}

if (-not (Test-Path (Join-Path $root "node_modules"))) {
    Write-Host "Installing frontend packages..." -ForegroundColor Yellow
    Set-Location $root
    npm.cmd install
}

Write-Host "Launching FastAPI backend on http://127.0.0.1:8000 ..." -ForegroundColor Green
Start-Process powershell -ArgumentList "-NoExit", "-Command", "Set-Location '$backendDir'; & '$venvPython' -m uvicorn app.main:app --reload --port 8000"

Write-Host "Launching Vite frontend on http://localhost:5173 ..." -ForegroundColor Green
Set-Location $root
npm.cmd run dev

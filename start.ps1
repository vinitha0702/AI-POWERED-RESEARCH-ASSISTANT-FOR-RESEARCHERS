Write-Host "Starting AI Research Assistant..." -ForegroundColor Green
Write-Host ""

Write-Host "Starting Backend Server..." -ForegroundColor Yellow
Set-Location "c:/Users/ADMIN/Desktop/AI_Research Assistant/backend"
Start-Process powershell -ArgumentList "-NoExit", "-Command", "python app.py"

Write-Host "Waiting for backend to start..." -ForegroundColor Gray
Start-Sleep -Seconds 3

Write-Host "Starting Frontend Server..." -ForegroundColor Yellow
Set-Location "c:/Users/ADMIN/Desktop/AI_Research Assistant/frontend"
Start-Process powershell -ArgumentList "-NoExit", "-Command", "npm start"

Write-Host ""
Write-Host "Both servers are starting..." -ForegroundColor Green
Write-Host "Backend: http://127.0.0.1:5000" -ForegroundColor Cyan
Write-Host "Frontend: http://localhost:3000" -ForegroundColor Cyan
Write-Host ""
Write-Host "Press any key to exit..." -ForegroundColor Gray
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")

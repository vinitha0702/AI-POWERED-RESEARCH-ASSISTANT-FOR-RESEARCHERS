@echo off
echo Checking AI Research Assistant Status...
echo.

echo Testing Backend Connection...
curl http://127.0.0.1:5000/health 2>nul
if %errorlevel% equ 0 (
    echo [OK] Backend is running
) else (
    echo [FAIL] Backend is NOT running
    echo Starting backend...
    cd "c:/Users/ADMIN/Desktop/AI_Research Assistant/backend"
    start "Backend Server" cmd /k "python app.py"
    echo Wait 10 seconds for backend to start...
    timeout /t 10 /nobreak > nul
)

echo.
echo Testing Frontend Connection...
curl http://localhost:3000 2>nul
if %errorlevel% equ 0 (
    echo [OK] Frontend is running
) else (
    echo [FAIL] Frontend is NOT running
    echo Starting frontend...
    cd "c:/Users/ADMIN/Desktop/AI_Research Assistant/frontend"
    start "Frontend Server" cmd /k "npm start"
)

echo.
echo Status check complete!
echo Backend: http://127.0.0.1:5000
echo Frontend: http://localhost:3000
echo.
pause

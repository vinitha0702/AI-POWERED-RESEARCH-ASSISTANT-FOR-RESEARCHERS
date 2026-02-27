@echo off
echo Starting AI Research Assistant...
echo.

echo Killing any existing processes...
taskkill /f /im python.exe 2>nul
taskkill /f /im node.exe 2>nul
timeout /t 2 /nobreak > nul

echo Starting Backend Server...
cd "c:/Users/ADMIN/Desktop/AI_Research Assistant/backend"
start "Backend Server" cmd /k "python app.py"

echo Waiting for backend to start...
timeout /t 5 /nobreak > nul

echo Testing backend connection...
curl http://127.0.0.1:5000/health 2>nul
if %errorlevel% neq 0 (
    echo Backend failed to start! Trying again...
    timeout /t 3 /nobreak > nul
)

echo Starting Frontend Server...
cd "c:/Users/ADMIN/Desktop/AI_Research Assistant/frontend"
start "Frontend Server" cmd /k "npm start"

echo.
echo Both servers are starting...
echo Backend: http://127.0.0.1:5000
echo Frontend: http://localhost:3000
echo.
echo Wait 30 seconds for both servers to fully load before uploading!
echo.
echo Press any key to exit...
pause > nul

@echo off
echo =============================================
echo  Facial Emotion Detector - Startup
echo =============================================

REM Check model file
if not exist "backend\best_model.weights.h5" (
    echo.
    echo [ERROR] Model file not found!
    echo Please copy best_model.weights.h5 into the backend\ folder.
    echo.
    pause
    exit /b 1
)

echo [1/2] Starting Python backend...
start "Emotion Backend" cmd /k "cd backend && python server.py"

timeout /t 5 /nobreak >nul

echo [2/2] Starting React frontend...
start "Emotion Frontend" cmd /k "cd frontend && npm install && npm start"

echo.
echo Both services are starting!
echo  Backend : http://localhost:5000
echo  Frontend: http://localhost:3000
echo.
pause

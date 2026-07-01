#!/bin/bash
echo "============================================="
echo " Facial Emotion Detector - Startup"
echo "============================================="

if [ ! -f "backend/best_model.weights.h5" ]; then
    echo ""
    echo "[ERROR] Model file not found!"
    echo "Please copy best_model.weights.h5 into the backend/ folder."
    echo ""
    exit 1
fi

echo "[1/2] Starting Python backend..."
cd backend
python server.py &
BACKEND_PID=$!
cd ..

sleep 5

echo "[2/2] Starting React frontend..."
cd frontend
npm install && npm start &
cd ..

echo ""
echo "Both services started!"
echo "  Backend : http://localhost:5000"
echo "  Frontend: http://localhost:3000"
echo ""
echo "Press Ctrl+C to stop both."
wait $BACKEND_PID

#!/bin/bash
# Run Pose Detector (MediaPipe - Fast & Simple)
cd "$(dirname "$0")"

echo "🧍 Starting Pose Detector..."
echo "=============================="
echo ""

# Initialize pyenv if available
if command -v pyenv &> /dev/null; then
    eval "$(pyenv init -)"
fi

# Find best camera
CAMERA_IDX=$(python3 -c "
import cv2
best = 0
for i in range(5):
    cap = cv2.VideoCapture(i)
    if cap.isOpened():
        ret, frame = cap.read()
        if ret:
            best = i
    cap.release()
print(best)
" 2>/dev/null)

echo "📹 Using camera: $CAMERA_IDX"
echo ""

cd 04-mediapipe-pose

# Check if MediaPipe is installed
if python3 -c "import mediapipe" 2>/dev/null; then
    echo "✅ MediaPipe found - starting pose detection..."
    python3 main_webcam.py
else
    echo "⚠️  MediaPipe not installed"
    echo ""
    echo "Installing MediaPipe..."
    eval "$(pyenv init -)" 2>/dev/null
    ~/.pyenv/versions/3.11.9/bin/python3 -m pip install mediapipe --quiet 2>&1 | tail -3
    
    if python3 -c "import mediapipe" 2>/dev/null; then
        echo "✅ MediaPipe installed - starting..."
        python3 main_webcam.py
    else
        echo "❌ Could not install MediaPipe"
        echo ""
        echo "Trying MMPose instead..."
        cd ../05-mmpose-advanced
        ./LAUNCH.sh
    fi
fi


#!/bin/bash
# Run Frame Analyzer (Ball Tracking with Speed)
cd "$(dirname "$0")"

echo "📊 Starting Frame Analyzer (Ball Speed Tracking)..."
echo "===================================================="
echo ""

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

cd 02-ball-tracking-graph

if [ -f "ball_tracking_with_speed.py" ]; then
    echo "✅ Starting ball tracking with speed calculation..."
    echo "   Shows speed in mph in real-time!"
    echo ""
    python3 ball_tracking_with_speed.py
else
    echo "⚠️  Speed script not found, using regular tracking..."
    python3 ball_tracking.py
fi


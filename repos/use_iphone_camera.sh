#!/bin/bash
# Script to find and use iPhone camera

echo "📱 iPhone Camera Setup"
echo "======================"
echo ""

# Step 1: Check if iPhone is connected
echo "Step 1: Checking for iPhone camera..."
python3 find_camera.py

echo ""
echo "Step 2: If iPhone camera found, it will be used automatically"
echo ""
echo "To manually set camera index, edit scripts and change:"
echo "  cv2.VideoCapture(0)  ->  cv2.VideoCapture(1)  # or 2, 3, etc."
echo ""

# Find iPhone camera index
IPHONE_CAMERA=$(python3 -c "
import cv2
for i in range(10):
    cap = cv2.VideoCapture(i)
    if cap.isOpened():
        ret, frame = cap.read()
        if ret:
            cap.release()
            print(i)
            break
    cap.release()
" | tail -1)

if [ ! -z "$IPHONE_CAMERA" ]; then
    echo "✅ iPhone camera detected at index: $IPHONE_CAMERA"
    echo ""
    echo "All scripts will now use camera index $IPHONE_CAMERA"
    export IPHONE_CAMERA_INDEX=$IPHONE_CAMERA
else
    echo "⚠️  iPhone camera not detected"
    echo ""
    echo "Setup instructions:"
    echo "1. Connect iPhone to Mac via USB"
    echo "2. On iPhone: Settings > Face ID & Passcode > Allow Accessories When Locked"
    echo "3. On Mac: System Settings > Privacy & Security > Camera > Allow Continuity Camera"
    echo "4. Run this script again"
fi


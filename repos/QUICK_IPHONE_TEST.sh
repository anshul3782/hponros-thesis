#!/bin/bash
# Quick test to verify iPhone camera works
cd "$(dirname "$0")"

echo "📱 iPhone Camera Quick Test"
echo "============================"
echo ""

# Find iPhone camera
echo "Step 1: Finding iPhone camera..."
IPHONE_IDX=$(python3 find_camera.py 2>&1 | grep -E "Camera [0-9]+: Available" | tail -1 | grep -oE "[0-9]+" | tail -1)

if [ -z "$IPHONE_IDX" ]; then
    echo ""
    echo "❌ iPhone camera not detected!"
    echo ""
    echo "Please:"
    echo "1. Connect iPhone via USB"
    echo "2. Enable Continuity Camera (see IPHONE_SETUP_GUIDE.txt)"
    echo "3. Run this script again"
    exit 1
fi

echo ""
echo "✅ iPhone camera found at index: $IPHONE_IDX"
echo ""
echo "Step 2: Testing camera..."
echo ""

# Quick test
python3 -c "
import cv2
import sys
idx = $IPHONE_IDX
cap = cv2.VideoCapture(idx)
if cap.isOpened():
    ret, frame = cap.read()
    if ret:
        print(f'✅ SUCCESS! iPhone camera {idx} is working!')
        print(f'   Resolution: {frame.shape[1]}x{frame.shape[0]}')
        print('')
        print('🎉 You can now use iPhone camera in all scripts!')
        print('')
        print('Try:')
        print('  cd 01-color-ball-tracking')
        print('  ./LAUNCH.sh')
    else:
        print('⚠️  Camera opened but cannot read frames')
        sys.exit(1)
else:
    print('❌ Cannot open camera')
    sys.exit(1)
cap.release()
"

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ iPhone camera is ready to use!"
    echo ""
    echo "All scripts will automatically use iPhone camera."
    echo "Just run: cd repos/01-color-ball-tracking && ./LAUNCH.sh"
fi


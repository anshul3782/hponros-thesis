#!/bin/bash
# Run Both: Pose Detector + Frame Analyzer
cd "$(dirname "$0")"

echo "🚀 Starting Pose Detector + Frame Analyzer"
echo "============================================"
echo ""

# Check camera
python3 use_wireless_iphone.py 2>&1 | grep -E "Camera|Available|works" | head -3

echo ""
echo "Choose what to run:"
echo "1. Pose Detector (MediaPipe)"
echo "2. Frame Analyzer (Ball Speed)"
echo "3. Both (in separate windows)"
echo ""
read -p "Enter choice (1/2/3): " choice

case $choice in
    1)
        ./RUN_POSE_DETECTOR.sh
        ;;
    2)
        ./RUN_FRAME_ANALYZER.sh
        ;;
    3)
        echo "Starting both..."
        ./RUN_POSE_DETECTOR.sh &
        sleep 2
        ./RUN_FRAME_ANALYZER.sh &
        wait
        ;;
    *)
        echo "Invalid choice. Running pose detector..."
        ./RUN_POSE_DETECTOR.sh
        ;;
esac


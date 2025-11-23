#!/bin/bash
# Master launcher - Test all repositories
cd "$(dirname "$0")"

echo "=========================================="
echo "  Sports Tracking Repositories Launcher"
echo "=========================================="
echo ""
echo "Available repositories:"
echo "  1. Color-Based Ball Tracking"
echo "  2. Ball Tracking with Graph"
echo "  3. YOLOv3 + KCF Tracker"
echo "  4. MediaPipe Pose Detection"
echo "  5. MMPose Advanced"
echo "  6. AlphaPose"
echo "  7. Object Tracking"
echo "  8. Roboflow Sports"
echo "  9. Tennis Tracking"
echo ""
read -p "Enter repository number (1-9) or 'all' to test: " choice

case $choice in
    1)
        cd 01-color-ball-tracking && ./LAUNCH.sh
        ;;
    2)
        cd 02-ball-tracking-graph && ./LAUNCH.sh
        ;;
    3)
        cd 03-yolo-kcf-tracking && ./LAUNCH.sh
        ;;
    4)
        cd 04-mediapipe-pose && ./LAUNCH.sh
        ;;
    5)
        cd 05-mmpose-advanced && ./LAUNCH.sh
        ;;
    6)
        cd 06-alphapose && ./LAUNCH.sh
        ;;
    7)
        cd 07-object-tracking && ./LAUNCH.sh
        ;;
    8)
        cd 08-roboflow-sports && ./LAUNCH.sh
        ;;
    9)
        cd 09-tennis-tracking && ./LAUNCH.sh
        ;;
    all)
        echo "Testing all repositories..."
        for dir in */; do
            if [ -f "$dir/LAUNCH.sh" ]; then
                echo ""
                echo "=========================================="
                echo "Testing: $dir"
                echo "=========================================="
                cd "$dir"
                ./LAUNCH.sh &
                sleep 3
                pkill -f "$(basename $dir)" || true
                cd ..
            fi
        done
        ;;
    *)
        echo "Invalid choice. Exiting."
        exit 1
        ;;
esac


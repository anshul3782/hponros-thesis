#!/bin/bash
# Automated test script - runs each repository for 10 seconds

cd "$(dirname "$0")"

echo "=========================================="
echo "  AUTOMATED TEST - ALL 9 REPOSITORIES"
echo "=========================================="
echo ""
echo "Each repository will run for 10 seconds"
echo "Look for camera windows to appear!"
echo ""
echo "Starting in 3 seconds..."
sleep 3

# Initialize pyenv if available
if command -v pyenv &> /dev/null; then
    eval "$(pyenv init -)"
fi

repos=(
    "01-color-ball-tracking:Color-Based Ball Tracking"
    "02-ball-tracking-graph:Ball Tracking with Graph"
    "03-yolo-kcf-tracking:YOLOv3 + KCF Tracker"
    "04-mediapipe-pose:MediaPipe Pose Detection"
    "05-mmpose-advanced:MMPose Advanced"
    "06-alphapose:AlphaPose"
    "07-object-tracking:Object Tracking"
    "08-roboflow-sports:Roboflow Sports"
    "09-tennis-tracking:Tennis Tracking"
)

total=${#repos[@]}
current=1

for repo_info in "${repos[@]}"; do
    IFS=':' read -r dir name <<< "$repo_info"
    
    echo ""
    echo "=========================================="
    echo "  [$current/$total] Testing: $name"
    echo "  Directory: $dir"
    echo "=========================================="
    echo ""
    
    if [ ! -d "$dir" ]; then
        echo "❌ Directory not found: $dir"
        ((current++))
        continue
    fi
    
    cd "$dir" || {
        echo "❌ Could not enter directory: $dir"
        ((current++))
        continue
    }
    
    if [ ! -f "LAUNCH.sh" ]; then
        echo "❌ LAUNCH.sh not found in $dir"
        cd ..
        ((current++))
        continue
    fi
    
    echo "🚀 Launching $name..."
    echo "   (Will run for 10 seconds)"
    echo ""
    
    # Launch in background
    ./LAUNCH.sh > /tmp/repo_${current}_output.log 2>&1 &
    LAUNCH_PID=$!
    
    # Wait 10 seconds
    sleep 10
    
    # Kill the process and all its children
    echo "⏹️  Stopping $name..."
    pkill -P $LAUNCH_PID 2>/dev/null
    kill $LAUNCH_PID 2>/dev/null
    pkill -f "$dir" 2>/dev/null
    
    # Close any OpenCV windows
    pkill -f "opencv\|cv2\|imshow" 2>/dev/null || true
    
    # Wait a moment for cleanup
    sleep 1
    
    echo "✅ Tested: $name"
    echo ""
    
    cd ..
    ((current++))
    
    # Brief pause between tests
    sleep 2
done

echo ""
echo "=========================================="
echo "  TESTING COMPLETE!"
echo "=========================================="
echo ""
echo "Summary:"
echo "  - Tested $total repositories"
echo "  - Each ran for 10 seconds"
echo ""
echo "Check the camera windows that appeared."
echo "If any failed, check the logs in /tmp/repo_*_output.log"
echo ""


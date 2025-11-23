#!/bin/bash
# Automated test script with verbose output

cd "$(dirname "$0")"

echo "=========================================="
echo "  AUTOMATED TEST - ALL 9 REPOSITORIES"
echo "=========================================="
echo ""
echo "Each repository will run for 10 seconds"
echo "Look for camera windows to appear!"
echo ""
read -p "Press ENTER to start testing..." 

# Initialize pyenv if available
if command -v pyenv &> /dev/null; then
    eval "$(pyenv init -)"
    echo "✅ Pyenv initialized"
fi

repos=(
    "01-color-ball-tracking:Color-Based Ball Tracking:ball_tracking.py"
    "02-ball-tracking-graph:Ball Tracking with Graph:ball_tracking.py"
    "03-yolo-kcf-tracking:YOLOv3 + KCF Tracker:tracking.py"
    "04-mediapipe-pose:MediaPipe Pose Detection:main_webcam.py"
    "05-mmpose-advanced:MMPose Advanced:demo/topdown_demo_with_mmdet.py"
    "06-alphapose:AlphaPose:scripts/demo_inference.py"
    "07-object-tracking:Object Tracking:object_tracking.py"
    "08-roboflow-sports:Roboflow Sports:examples/soccer/main.py"
    "09-tennis-tracking:Tennis Tracking:predict_video.py"
)

total=${#repos[@]}
current=1
passed=0
failed=0

for repo_info in "${repos[@]}"; do
    IFS=':' read -r dir name script <<< "$repo_info"
    
    echo ""
    echo "=========================================="
    echo "  [$current/$total] Testing: $name"
    echo "  Directory: $dir"
    echo "=========================================="
    echo ""
    
    if [ ! -d "$dir" ]; then
        echo "❌ FAILED: Directory not found: $dir"
        ((failed++))
        ((current++))
        continue
    fi
    
    cd "$dir" || {
        echo "❌ FAILED: Could not enter directory: $dir"
        ((failed++))
        ((current++))
        continue
    }
    
    # Check if launch script exists
    if [ -f "LAUNCH.sh" ]; then
        echo "🚀 Using LAUNCH.sh script..."
        ./LAUNCH.sh > /tmp/repo_${current}_output.log 2>&1 &
        LAUNCH_PID=$!
    elif [ -f "$script" ]; then
        echo "🚀 Running script directly: $script"
        python3 "$script" > /tmp/repo_${current}_output.log 2>&1 &
        LAUNCH_PID=$!
    else
        echo "⚠️  WARNING: No launch script or main script found"
        echo "   Skipping..."
        cd ..
        ((failed++))
        ((current++))
        continue
    fi
    
    echo "   Process ID: $LAUNCH_PID"
    echo "   Running for 10 seconds..."
    echo "   (Check for camera window)"
    
    # Wait 10 seconds with progress
    for i in {10..1}; do
        echo -ne "   ⏱️  $i seconds remaining...\r"
        sleep 1
    done
    echo -ne "   ✅ Time's up!                    \n"
    
    # Kill the process
    echo "⏹️  Stopping process..."
    pkill -P $LAUNCH_PID 2>/dev/null
    kill $LAUNCH_PID 2>/dev/null
    pkill -f "$dir" 2>/dev/null
    pkill -f "$script" 2>/dev/null
    
    # Close OpenCV windows
    pkill -f "opencv\|cv2\|imshow" 2>/dev/null || true
    
    # Check if it ran successfully
    if [ -f "/tmp/repo_${current}_output.log" ]; then
        if grep -q "error\|Error\|ERROR\|Traceback\|Failed" /tmp/repo_${current}_output.log; then
            echo "⚠️  WARNING: Errors detected in log"
            echo "   Check: /tmp/repo_${current}_output.log"
            ((failed++))
        else
            echo "✅ SUCCESS: $name ran without errors"
            ((passed++))
        fi
    else
        echo "✅ SUCCESS: $name launched (no errors in log)"
        ((passed++))
    fi
    
    cd ..
    ((current++))
    
    # Brief pause between tests
    echo ""
    sleep 2
done

echo ""
echo "=========================================="
echo "  TESTING COMPLETE!"
echo "=========================================="
echo ""
echo "Results:"
echo "  ✅ Passed: $passed"
echo "  ❌ Failed: $failed"
echo "  📊 Total:  $total"
echo ""
echo "Logs available in: /tmp/repo_*_output.log"
echo ""


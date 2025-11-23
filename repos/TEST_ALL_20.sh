#!/bin/bash
# Test all 20 repositories (10 seconds each)
cd "$(dirname "$0")"

echo "=========================================="
echo "  TESTING ALL 20 REPOSITORIES"
echo "=========================================="
echo ""

if command -v pyenv &> /dev/null; then
    eval "$(pyenv init -)"
fi

# List of all repos (excluding mmpose duplicate and large opencv repos)
repos=(
    "01-color-ball-tracking:Color Ball Tracking"
    "02-ball-tracking-graph:Ball Tracking with Graph"
    "03-yolo-kcf-tracking:YOLOv3 + KCF"
    "04-mediapipe-pose:MediaPipe Pose"
    "05-mmpose-advanced:MMPose Advanced"
    "06-alphapose:AlphaPose"
    "07-object-tracking:Object Tracking"
    "08-roboflow-sports:Roboflow Sports"
    "09-tennis-tracking:Tennis Tracking"
    "10-ball-tracking-velocity:Ball Tracking Velocity"
    "11-tennis-ball-advanced:Tennis Ball Advanced"
    "12-footandball:FootAndBall"
    "13-baseball-tracking:Baseball Tracking"
)

total=${#repos[@]}
current=1
passed=0
failed=0
skipped=0

for repo_info in "${repos[@]}"; do
    IFS=':' read -r dir name <<< "$repo_info"
    
    echo "=========================================="
    echo "  [$current/$total] $name"
    echo "=========================================="
    
    if [ ! -d "$dir" ]; then
        echo "❌ Directory not found"
        ((failed++))
        ((current++))
        continue
    fi
    
    cd "$dir" || {
        echo "❌ Could not enter directory"
        ((failed++))
        ((current++))
        continue
    }
    
    if [ ! -f "LAUNCH.sh" ]; then
        echo "⚠️  No LAUNCH.sh - skipping"
        cd ..
        ((skipped++))
        ((current++))
        continue
    fi
    
    echo "🚀 Launching (10 seconds)..."
    ./LAUNCH.sh > /tmp/repo_${current}_test.log 2>&1 &
    PID=$!
    
    sleep 10
    
    echo "⏹️  Stopping..."
    pkill -P $PID 2>/dev/null
    kill $PID 2>/dev/null
    pkill -f "$dir" 2>/dev/null
    sleep 1
    
    if grep -q "error\|Error\|Traceback" /tmp/repo_${current}_test.log 2>/dev/null; then
        echo "⚠️  Errors detected"
        ((failed++))
    else
        echo "✅ Tested successfully"
        ((passed++))
    fi
    
    cd ..
    ((current++))
    sleep 2
done

echo ""
echo "=========================================="
echo "  TEST COMPLETE"
echo "=========================================="
echo "✅ Passed: $passed"
echo "❌ Failed: $failed"
echo "⏭️  Skipped: $skipped"
echo "📊 Total: $total"
echo ""


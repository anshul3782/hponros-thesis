#!/usr/bin/env python3
"""Find available cameras including iPhone"""
import cv2
import sys

print("🔍 Searching for cameras...")
print("=" * 50)

available_cameras = []
for i in range(10):  # Check first 10 camera indices
    cap = cv2.VideoCapture(i)
    if cap.isOpened():
        ret, frame = cap.read()
        if ret:
            height, width = frame.shape[:2]
            print(f"✅ Camera {i}: Available")
            print(f"   Resolution: {width}x{height}")
            available_cameras.append(i)
        cap.release()
    else:
        cap.release()

print("=" * 50)
if available_cameras:
    print(f"\n📱 Found {len(available_cameras)} camera(s): {available_cameras}")
    print(f"\n💡 To use iPhone camera, use index: {available_cameras[-1] if len(available_cameras) > 1 else available_cameras[0]}")
    print("\nMost likely iPhone is camera index:", available_cameras[-1] if len(available_cameras) > 1 else "0")
else:
    print("\n❌ No cameras found!")
    print("\nTo use iPhone camera:")
    print("1. Connect iPhone to Mac via USB")
    print("2. Enable Continuity Camera:")
    print("   iPhone: Settings > Face ID & Passcode > Allow Accessories When Locked")
    print("   Mac: System Settings > Camera > Allow Continuity Camera")
    print("3. Run this script again")


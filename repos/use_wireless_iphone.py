#!/usr/bin/env python3
"""
Wireless iPhone Camera Detector
Automatically finds and uses iPhone camera (wireless or wired)
"""
import cv2
import sys
import os

def find_iphone_camera():
    """Find iPhone camera - tries wireless first, then wired"""
    print("🔍 Searching for iPhone camera...")
    print("=" * 50)
    
    available_cameras = []
    
    # Check all camera indices
    for i in range(10):
        cap = cv2.VideoCapture(i)
        if cap.isOpened():
            ret, frame = cap.read()
            if ret:
                height, width = frame.shape[:2]
                print(f"✅ Camera {i}: Available ({width}x{height})")
                available_cameras.append(i)
                
                # Test if it's iPhone (usually higher resolution)
                if width >= 1280 or height >= 720:
                    print(f"   📱 Likely iPhone camera (high resolution)")
            cap.release()
        cap.release()
    
    print("=" * 50)
    
    if available_cameras:
        # Prefer higher index (usually iPhone) or highest resolution
        if len(available_cameras) > 1:
            iphone_idx = available_cameras[-1]  # Usually iPhone is last
            print(f"\n📱 Using iPhone camera at index: {iphone_idx}")
        else:
            iphone_idx = available_cameras[0]
            print(f"\n📹 Using camera at index: {iphone_idx}")
        
        return iphone_idx
    else:
        print("\n❌ No cameras found!")
        print("\nFor WIRELESS iPhone camera:")
        print("1. Make sure iPhone and Mac are on SAME WiFi")
        print("2. Enable Continuity Camera (no USB needed!)")
        print("3. Or install EpocCam app (free)")
        return None

def test_camera(camera_idx):
    """Test if camera works"""
    print(f"\n🧪 Testing camera {camera_idx}...")
    cap = cv2.VideoCapture(camera_idx)
    
    if not cap.isOpened():
        print("❌ Cannot open camera")
        return False
    
    ret, frame = cap.read()
    if ret:
        height, width = frame.shape[:2]
        print(f"✅ Camera {camera_idx} works!")
        print(f"   Resolution: {width}x{height}")
        cap.release()
        return True
    else:
        print("❌ Cannot read from camera")
        cap.release()
        return False

if __name__ == "__main__":
    camera_idx = find_iphone_camera()
    
    if camera_idx is not None:
        if test_camera(camera_idx):
            print(f"\n✅ SUCCESS! Use camera index {camera_idx} in your scripts")
            print(f"\nExample:")
            print(f"  cap = cv2.VideoCapture({camera_idx})")
            print(f"\nOr set environment variable:")
            print(f"  export IPHONE_CAMERA_INDEX={camera_idx}")
            os.environ['IPHONE_CAMERA_INDEX'] = str(camera_idx)
        else:
            print("\n⚠️  Camera found but not working properly")
    else:
        print("\n💡 TIP: For wireless, try EpocCam app (easiest method)")


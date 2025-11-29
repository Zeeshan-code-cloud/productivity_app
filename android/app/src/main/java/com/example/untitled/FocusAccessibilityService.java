package com.example.untitled;

import android.accessibilityservice.AccessibilityService;
import android.view.accessibility.AccessibilityEvent;
import android.util.Log;

public class FocusAccessibilityService extends AccessibilityService {

    @Override
    public void onAccessibilityEvent(AccessibilityEvent event) {
        // Handle accessibility events here
        Log.d("FocusAccessibilityService", "Event: " + event.toString());
    }

    @Override
    public void onInterrupt() {
        // Called when the system interrupts the service
        Log.d("FocusAccessibilityService", "Service interrupted");
    }
}

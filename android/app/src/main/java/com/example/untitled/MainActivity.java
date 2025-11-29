package com.example.untitled;

import android.app.AppOpsManager;
import android.app.usage.UsageStats;
import android.app.usage.UsageStatsManager;
import android.content.Context;
import android.content.Intent;              // ✅ Import Intent
import android.provider.Settings;          // ✅ Import Settings
import android.view.accessibility.AccessibilityManager; // ✅ Import AccessibilityManager
import android.os.Process;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import io.flutter.embedding.android.FlutterActivity;
import io.flutter.embedding.engine.FlutterEngine;
import io.flutter.plugin.common.MethodChannel;

public class MainActivity extends FlutterActivity {
    private static final String CHANNEL = "usage_stats_channel";

    @Override
    public void configureFlutterEngine(FlutterEngine flutterEngine) {
        super.configureFlutterEngine(flutterEngine);

        new MethodChannel(flutterEngine.getDartExecutor().getBinaryMessenger(), CHANNEL)
                .setMethodCallHandler((call, result) -> {
                    switch (call.method) {
                        case "getUsageStats":
                            long start = call.argument("start");
                            long end = call.argument("end");
                            UsageStatsManager usageStatsManager =
                                    (UsageStatsManager) getSystemService(Context.USAGE_STATS_SERVICE);
                            List<UsageStats> stats = usageStatsManager.queryUsageStats(
                                    UsageStatsManager.INTERVAL_DAILY, start, end);

                            List<Map<String, Object>> mapped = new ArrayList<>();
                            for (UsageStats usage : stats) {
                                Map<String, Object> item = new HashMap<>();
                                item.put("packageName", usage.getPackageName());
                                item.put("totalTimeForeground", usage.getTotalTimeInForeground());
                                item.put("lastTimeUsed", usage.getLastTimeUsed());
                                mapped.add(item);
                            }
                            result.success(mapped);
                            break;

                        case "hasUsageAccess":
                            AppOpsManager appOps = (AppOpsManager) getSystemService(Context.APP_OPS_SERVICE);
                            int mode = appOps.checkOpNoThrow(
                                    AppOpsManager.OPSTR_GET_USAGE_STATS,
                                    Process.myUid(),
                                    getApplicationContext().getPackageName()
                            );
                            result.success(mode == AppOpsManager.MODE_ALLOWED);
                            break;

                        case "openUsageAccessSettings":
                            Intent usageIntent = new Intent(Settings.ACTION_USAGE_ACCESS_SETTINGS);
                            usageIntent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
                            startActivity(usageIntent);
                            result.success(null);
                            break;

                        case "openAccessibilitySettings":
                            Intent accIntent = new Intent(Settings.ACTION_ACCESSIBILITY_SETTINGS);
                            accIntent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
                            startActivity(accIntent);
                            result.success(null);
                            break;

                        case "hasAccessibilityAccess":
                            AccessibilityManager am = (AccessibilityManager) getSystemService(Context.ACCESSIBILITY_SERVICE);
                            boolean enabled = am.isEnabled();
                            result.success(enabled);
                            break;

                        default:
                            result.notImplemented();
                            break;
                    }
                });
    }
}

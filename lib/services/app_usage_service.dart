import 'package:flutter/services.dart';

class UsageStatsHelper {
  static const MethodChannel _channel = MethodChannel('usage_stats_channel');

  /// Get usage stats for all apps between [start] and [end]
  static Future<List<Map<String, dynamic>>> getUsageStats(
      DateTime start, DateTime end) async {
    final result = await _channel.invokeMethod('getUsageStats', {
      'start': start.millisecondsSinceEpoch,
      'end': end.millisecondsSinceEpoch,
    });
    return List<Map<String, dynamic>>.from(result);
  }

  /// Check if usage access is granted
  static Future<bool> hasUsageAccess() async {
    final result = await _channel.invokeMethod('hasUsageAccess');
    return result == true;
  }

  /// Open the Usage Access settings screen
  static Future<void> openUsageAccessSettings() async {
    await _channel.invokeMethod('openUsageAccessSettings');
  }

  /// Check if accessibility service is enabled
  static Future<bool> hasAccessibilityAccess() async {
    final result = await _channel.invokeMethod('hasAccessibilityAccess');
    return result == true;
  }

  /// Open Accessibility settings screen
  static Future<void> openAccessibilitySettings() async {
    await _channel.invokeMethod('openAccessibilitySettings');
  }
}

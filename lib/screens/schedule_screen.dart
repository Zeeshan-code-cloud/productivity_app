import 'package:flutter/material.dart';
import 'package:device_apps/device_apps.dart';

class ScheduleScreen extends StatefulWidget {
  final List<Application> selectedApps;

  const ScheduleScreen({super.key, required this.selectedApps});

  @override
  State<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends State<ScheduleScreen> {
  int _limitMinutes = 60;

  void _saveSchedule() {
    // Convert selected apps into ScheduledApp models
    final now = DateTime.now();
    final scheduledApps = widget.selectedApps.map((app) {
      return {
        "packageName": app.packageName,
        "appName": app.appName,
        "limitMinutes": _limitMinutes,
        "startTime": now.toIso8601String(),
      };
    }).toList();

    // TODO: Save to persistent storage (Hive/SQLite/shared_preferences)
    // For demo, just pop back with result
    Navigator.pop(context, scheduledApps);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Set Schedule")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text("Set time limit (minutes):"),
            Slider(
              value: _limitMinutes.toDouble(),
              min: 15,
              max: 120,
              divisions: 21,
              label: "$_limitMinutes min",
              onChanged: (val) {
                setState(() => _limitMinutes = val.toInt());
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _saveSchedule,
              child: const Text("Save"),
            ),
          ],
        ),
      ),
    );
  }
}

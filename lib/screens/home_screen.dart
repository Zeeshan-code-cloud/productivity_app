
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import '../services/app_usage_service.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {


  List<Map<String, dynamic>> _usageStats = [];

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkPermissionsAndFetch();
    });
  }



  Future<void> _checkPermissionsAndFetch() async {
    bool hasUsageAccess = await UsageStatsHelper.hasUsageAccess();
    bool hasNotificationPermission = await Permission.notification.isGranted;
    bool hasAccessibilityAccess = await UsageStatsHelper.hasAccessibilityAccess();

    if (!hasUsageAccess || !hasNotificationPermission || !hasAccessibilityAccess) {
      _showCombinedPermissionDialog(hasUsageAccess, hasNotificationPermission, hasAccessibilityAccess);
    } else {
      await _fetchUsageStats();
    }
  }

  Future<void> _fetchUsageStats() async {
    DateTime end = DateTime.now();
    DateTime start = end.subtract(const Duration(hours: 1));

    List<Map<String, dynamic>> stats =
    await UsageStatsHelper.getUsageStats(start, end);

    setState(() {
      _usageStats = stats;
    });
  }

  void _showCombinedPermissionDialog(
      bool hasUsageAccess, bool hasNotificationPermission, bool hasAccessibilityAccess) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: const Text("Permissions Required"),
        content: const Text(
            "To help you stay focused, please grant:\n\n"
                "1. Usage Access (to track app usage)\n"
                "2. Notifications (to warn before limits)\n"
                "3. Accessibility Service (to block distracting apps)\n\n"
                "Tap Continue to grant permissions."
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(context);

              if (!hasUsageAccess) {
                await UsageStatsHelper.openUsageAccessSettings();
              }

              if (!hasNotificationPermission) {
                await Permission.notification.request();
              }

              if (!hasAccessibilityAccess) {
                await UsageStatsHelper.openAccessibilitySettings();
              }

              await Future.delayed(const Duration(seconds: 2));
              _checkPermissionsAndFetch();
            },
            child: const Text("Continue"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        title: Text(
          "Dashboard",
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(onPressed: (){
            Navigator.of(context).pushNamed("/settingscreen");
          }, icon: Icon(Icons.settings))
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            // Greeting
            Text(
              "Good Morning, Zeeshan 👋",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 20),

            // Usage Summary Card
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: InkWell(
                  onTap: (){
                    Navigator.of(context).pushNamed("/StatisticsScreen");
                  },
                  child: Column(
                    children: [
                      Text(
                        "Today's Usage",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        height: 120,
                        width: 120,
                        child: CircularProgressIndicator(
                          value: 0.8, // 80% of limit used
                          strokeWidth: 10,
                          backgroundColor: Colors.grey.shade300,
                          valueColor: AlwaysStoppedAnimation(Colors.blue),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        "32 min used of 40 min limit",
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey.shade700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Active Schedules
            Row(
              children: [
                Text(
                  "Active Schedules",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Spacer(),
                ElevatedButton.icon(label: Text("App"),icon: Icon(Icons.add),onPressed: (){
                  Navigator.of(context).pushNamed("/add_app_screen");
                },)
              ],
            ),
            const SizedBox(height: 12),
            _ScheduleTile(
              appName: "TikTok",
              icon: Icons.play_circle_fill,
              status: "Blocked until 10:00 PM",
              blocked: true,
            ),
            _ScheduleTile(
              appName: "Instagram",
              icon: Icons.camera_alt,
              status: "Allowed (limit 40 min)",
              blocked: false,
            ),
            _ScheduleTile(
              appName: "Facebook",
              icon: Icons.facebook,
              status: "Blocked until 9:00 PM",
              blocked: true,
            ),
            const SizedBox(height: 24),

            // Quick Actions
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size.fromHeight(50),
                backgroundColor: Colors.blue.shade400,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {
                Navigator.of(context).pushNamed("/focus_mode_screen");
              },
              icon: const Icon(Icons.do_not_disturb_on),
              label: const Text("Enable Focus Mode"),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(50),
                side: BorderSide(color: Colors.blue.shade400),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {
                // TODO: Navigate to schedule editor
              },
              icon: const Icon(Icons.edit_calendar),
              label: const Text("Edit Schedules"),
            ),
          ],
        ),
      ),
    );
  }
}

class _ScheduleTile extends StatelessWidget {
  final String appName;
  final IconData icon;
  final String status;
  final bool blocked;

  const _ScheduleTile({
    required this.appName,
    required this.icon,
    required this.status,
    required this.blocked,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: blocked ? Colors.red.shade100 : Colors.green.shade100,
          child: Icon(icon, color: blocked ? Colors.red : Colors.green),
        ),
        title: Text(appName, style: TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(status),
        trailing: blocked
            ? const Icon(Icons.lock, color: Colors.red)
            : const Icon(Icons.check_circle, color: Colors.green),
      ),
    );
  }
}

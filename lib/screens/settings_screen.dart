import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool notificationsEnabled = true;
  bool strictBlocking = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text("Settings"),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.black87,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          SwitchListTile(
            title: const Text("Enable Notifications"),
            subtitle: const Text("Get alerts 5 minutes before your limit"),
            value: notificationsEnabled,
            onChanged: (val) => setState(() => notificationsEnabled = val),
          ),
          const Divider(),
          SwitchListTile(
            title: const Text("Strict Blocking"),
            subtitle: const Text("Show overlay and prevent app access"),
            value: strictBlocking,
            onChanged: (val) => setState(() => strictBlocking = val),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.accessibility_new),
            title: const Text("Accessibility Service"),
            subtitle: const Text("Required for blocking overlays"),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              // TODO: Open Android accessibility settings
            },
          ),
          ListTile(
            leading: const Icon(Icons.hourglass_bottom),
            title: const Text("Usage Access"),
            subtitle: const Text("Required to track app usage"),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              // TODO: Open Android usage access settings
            },
          ),
        ],
      ),
    );
  }
}

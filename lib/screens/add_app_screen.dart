import 'package:flutter/material.dart';
import 'package:device_apps/device_apps.dart';
import 'package:untitled/screens/schedule_screen.dart';

class AddAppScreen extends StatefulWidget {
  const AddAppScreen({super.key});

  @override
  State<AddAppScreen> createState() => _AddAppScreenState();
}

class _AddAppScreenState extends State<AddAppScreen> {
  List<Application> installedApps = [];
  List<Application> filteredApps = [];
  Set<String> selectedPackages = {};
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadApps();
    _searchController.addListener(_filterApps);
  }

  Future<void> _loadApps() async {
    List<Application> apps = await DeviceApps.getInstalledApplications(
      includeSystemApps: false,
      includeAppIcons: true,
    );
    setState(() {
      installedApps = apps;
      filteredApps = apps;
    });
  }

  void _filterApps() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      filteredApps = installedApps.where((app) {
        return app.appName.toLowerCase().contains(query);
      }).toList();
    });
  }

  void _toggleSelection(String packageName) {
    setState(() {
      if (selectedPackages.contains(packageName)) {
        selectedPackages.remove(packageName);
      } else {
        selectedPackages.add(packageName);
      }
    });
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Applications"),
        centerTitle: true,
        actions: [

        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: "Search apps...",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          Expanded(
            child: filteredApps.isEmpty
                ? const Center(child: Text("No apps found"))
                : ListView.builder(
              itemCount: filteredApps.length,
              itemBuilder: (_, i) {
                final app = filteredApps[i];
                final selected = selectedPackages.contains(app.packageName);
                return ListTile(
                  leading: app is ApplicationWithIcon
                      ? CircleAvatar(
                    backgroundImage: MemoryImage(app.icon),
                  )
                      : const CircleAvatar(child: Icon(Icons.apps)),
                  title: Text(app.appName),
                  subtitle: Text(app.packageName),
                  trailing: Checkbox(
                    value: selected,
                    onChanged: (_) => _toggleSelection(app.packageName),
                  ),
                  onTap: () => _toggleSelection(app.packageName),
                );
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: ElevatedButton(
            onPressed:(){
              final selectedApp = installedApps.where((app) {
                return selectedPackages.contains(app.packageName);
              }).toList();

              if(selectedApp.isEmpty){
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: const Text("No Application selected")));
                return;
              }

              Navigator.of(context).push(
                  MaterialPageRoute(
                      builder: (_) => ScheduleScreen(
                          selectedApps:  selectedApp
                      )));
            },
            style: ElevatedButton.styleFrom(
              minimumSize: const Size.fromHeight(50),
              backgroundColor: Colors.blueAccent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text("Save Selected Apps"),
          ),
        ),
      ),
    );
  }
}

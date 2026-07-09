import 'package:flutter/material.dart';

import '../../main.dart';
import '../auth/worker_login_screen.dart';
import '../profile/view_profile_screen.dart'; // your profile screen

class WorkerSettingsScreen extends StatefulWidget {
  const WorkerSettingsScreen({super.key});

  @override
  State<WorkerSettingsScreen> createState() => _WorkerSettingsScreenState();
}

class _WorkerSettingsScreenState extends State<WorkerSettingsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Settings"),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // View Profile
          Card(
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Colors.blueAccent,
                child: Icon(Icons.person, color: Colors.white),
              ),
              title: const Text("My Profile"),
              subtitle: const Text("View your profile details"),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ViewProfileScreen(),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 12),

          // Dark Mode Toggle
          Card(
            child: ValueListenableBuilder<ThemeMode>(
              valueListenable: themeNotifier,
              builder: (context, currentMode, _) {
                return SwitchListTile(
                  secondary: const CircleAvatar(
                    backgroundColor: Colors.purpleAccent,
                    child: Icon(Icons.brightness_6, color: Colors.white),
                  ),
                  title: const Text("Dark Mode"),
                  subtitle: const Text("Switch between light and dark theme"),
                  value: currentMode == ThemeMode.dark,
                  onChanged: (value) {
                    themeNotifier.value =
                    value ? ThemeMode.dark : ThemeMode.light;
                  },
                );
              },
            ),
          ),
          const SizedBox(height: 12),

          // Logout
          Card(
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Colors.redAccent,
                child: Icon(Icons.logout, color: Colors.white),
              ),
              title: const Text("Logout"),
              subtitle: const Text("Sign out from your account"),
              onTap: () {
                _showLogoutDialog(context);
              },
            ),
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Logout"),
        content: const Text("Are you sure you want to logout?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent,
            ),
            onPressed: () {
              Navigator.pop(context);

              // ✅ Clear navigation stack and go back to login
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                  builder: (context) => const WorkerLoginScreen(),
                ),
                    (route) => false,
              );
            },
            child: const Text("Logout"),
          ),
        ],
      ),
    );
  }
}
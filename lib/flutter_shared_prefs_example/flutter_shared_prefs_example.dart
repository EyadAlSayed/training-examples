import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/**
 * Created by Eng.Eyad AlSayed on 11/04/2026.
 * Shared Preferences Example (Local Key-Value Storage).
 */

void main() {
  runApp(const SharedPrefsApp());
}

class SharedPrefsApp extends StatelessWidget {
  const SharedPrefsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true),
      home: const SettingsScreen(),
    );
  }
}

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  // Controllers and state variables
  final TextEditingController _nameController = TextEditingController();
  bool _isDarkMode = false;
  String _savedName = 'Unknown';

  @override
  void initState() {
    super.initState();
    _loadSettings(); // Load data when the app starts
  }

  // 1. Load Data
  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      // Get data with a default value if key doesn't exist
      _savedName = prefs.getString('user_name') ?? 'Guest';
      _isDarkMode = prefs.getBool('dark_mode') ?? false;
      _nameController.text = _savedName;
    });
  }

  // 2. Save Data
  Future<void> _saveSettings() async {
    final prefs = await SharedPreferences.getInstance();

    // Set different types of data
    await prefs.setString('user_name', _nameController.text);
    await prefs.setBool('dark_mode', _isDarkMode);

    setState(() {
      _savedName = _nameController.text;
    });

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Settings Saved Successfully!')),
      );
    }
  }

  // 3. Clear/Remove Data
  Future<void> _clearSettings() async {
    final prefs = await SharedPreferences.getInstance();
    // await prefs.remove('user_name'); // To remove a specific key
    await prefs.clear(); // To remove EVERYTHING

    setState(() {
      _savedName = 'Guest';
      _isDarkMode = false;
      _nameController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Shared Preferences')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'User Profile',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Enter Name',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
            ),

            const SizedBox(height: 20),

            SwitchListTile(
              title: const Text('Dark Mode Preference'),
              subtitle: const Text('Save your theme choice locally'),
              value: _isDarkMode,
              onChanged: (bool value) {
                setState(() {
                  _isDarkMode = value;
                });
              },
            ),

            const Divider(height: 40),

            Text(
              'Saved Name: $_savedName',
              style: const TextStyle(fontSize: 18),
            ),
            Text(
              'Theme: ${_isDarkMode ? "Dark" : "Light"}',
              style: const TextStyle(fontSize: 18),
            ),

            const Spacer(),

            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _saveSettings,
                    icon: const Icon(Icons.save),
                    label: const Text('Save Settings'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green.shade50,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _clearSettings,
                    icon: const Icon(Icons.delete_forever),
                    label: const Text('Clear All'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.red,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

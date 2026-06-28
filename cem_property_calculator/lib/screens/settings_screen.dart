import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:url_launcher/url_launcher.dart';
import 'about_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _darkMode = false;

  @override
  void initState() {
    super.initState();
    _loadTheme();
  }

  // Load the theme preference from Hive
  Future<void> _loadTheme() async {
    final box = await Hive.openBox('settings');
    setState(() {
      _darkMode = box.get('darkMode', defaultValue: false);
    });
  }

  // Save the theme preference to Hive
  Future<void> _saveTheme(bool darkMode) async {
    final box = await Hive.openBox('settings');
    await box.put('darkMode', darkMode);
  }

  Future<void> openLink(BuildContext context, String url) async {
    final uri = Uri.parse(url);

    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );

      if (!launched) {
        await launchUrl(uri, mode: LaunchMode.inAppWebView);
      }
    } catch (e) {
      // Show error message
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("An error occurred: $e")));
    }
  }

  void openPrivacyPolicy(BuildContext context, String route) {
    openLink(context, route);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: const Text(''),
          // backgroundColor: Theme.of(context).primaryColor,
          elevation: 0,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Dark mode switch with custom padding and spacing
              Card(
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: SwitchListTile(
                    title: const Text('Dark Mode', style: TextStyle(fontSize: 18)),
                    subtitle: const Text('Enable dark theme for better night-time viewing.', style: TextStyle(fontSize: 14)),
                    value: _darkMode,
                    onChanged: (bool value) {
                      setState(() {
                        _darkMode = value;
                      });
                      _saveTheme(value);
                    },
                    activeColor: Colors.blue,
                    secondary: Icon(Icons.dark_mode, color: _darkMode ? Colors.blue : Colors.grey),
                  ),
                ),
              ),
              SizedBox(height: 20,),
              // About screen link with a leading icon
              Card(
                elevation: 4,
                child: ListTile(
                  leading: const Icon(Icons.info_outline, color: Colors.blue),
                  title: const Text('About', style: TextStyle(fontSize: 18)),
                  onTap: () {
                    // Navigate to About screen
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const AboutScreen(),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 20,),
              // Privacy Policy link with a leading icon
              Card(
                elevation: 4,
                child: ListTile(
                  leading: const Icon(Icons.lock_outline, color: Colors.blue),
                  title: const Text('Privacy Policy', style: TextStyle(fontSize: 18)),
                  onTap: () {
                    // Launch the Privacy Policy URL
                    openPrivacyPolicy(context, 'https://cempropertycalculator.cempropertiesltd.com');
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
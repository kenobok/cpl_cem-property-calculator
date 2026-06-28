import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  // Function to fetch the app version dynamically
  Future<String> getAppVersion() async {
    try {
      final packageInfo = await PackageInfo.fromPlatform();
      return packageInfo.version;
    } catch (e) {
      // Return an error message in case of failure
      return 'Error fetching version';
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: const Text('About', style: TextStyle(fontWeight: FontWeight.bold)),
          // backgroundColor: const Color(0xFFd4af37),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // App Title
              const Text(
                'Cem Property Calculator',
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              // App Description
              const Text(
                'Cem Property Calculator is an offline app that provides a variety of calculators to help with real estate-related tasks, including mortgage payment calculations, construction cost estimation, property ROI analysis, and material estimations. It is designed for use in Nigeria and provides results in Naira (₦).',
                style: TextStyle(fontSize: 16, height: 1.5),
              ),
              const SizedBox(height: 20),

              // Spacer to push version and footer to the bottom
              const Spacer(),

              // App Version and Footer
              FutureBuilder<String>(
                future: getAppVersion(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const CircularProgressIndicator();
                  }
                  if (snapshot.hasError) {
                    return Text(
                      '1.0.0',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    );
                  }

                  return Column(
                    children: [
                      // Version Number
                      Text(
                        'Version: ${snapshot.data ?? '1.0.0'}',
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                      const Divider(),
                      // Footer
                      Text(
                        '© 2026 C.E.M Properties Ltd. All rights reserved.',
                        style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
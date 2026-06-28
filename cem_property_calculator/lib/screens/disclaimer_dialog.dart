import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DisclaimerDialog extends StatelessWidget {
  const DisclaimerDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text("Disclaimer"),
      content: const SingleChildScrollView(
        child: Text(
          "This app provides financial and construction estimates "
          "for informational purposes only.\n\n"
          "It does not provide professional financial, legal, "
          "or engineering advice.\n\n"
          "Use results at your own discretion."
        ),
      ),
      actions: [
        FilledButton(
          onPressed: () async {
            final prefs = await SharedPreferences.getInstance();
            await prefs.setBool("disclaimerAccepted", true);
            Navigator.pop(context);
          },
          child: const Text("Accept"),
        )
      ],
    );
  }
}
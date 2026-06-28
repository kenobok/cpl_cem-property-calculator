import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'screens/main_screen.dart';
import 'screens/disclaimer_dialog.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);
  await Hive.initFlutter();
  await Hive.openBox('settings');

  runApp(const CemPropertyCalculator());
}

class CemPropertyCalculator extends StatelessWidget {
  const CemPropertyCalculator({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: Hive.box('settings').listenable(),
      builder: (context, Box box, _) {
        final darkMode = box.get('darkMode', defaultValue: false);
        
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Cem Property Calculator',
          theme: ThemeData.light(),
          darkTheme: ThemeData.dark(),
          themeMode: darkMode ? ThemeMode.dark : ThemeMode.light,
          home: SafeArea(child: const HomeWrapper()),
        );
      },
    );
  }
}

class HomeWrapper extends StatefulWidget {
  const HomeWrapper({super.key});

  @override
  State<HomeWrapper> createState() => _HomeWrapperState();
}

class _HomeWrapperState extends State<HomeWrapper> {
  bool _isDisclaimerAccepted = false;

  @override
  void initState() {
    super.initState();
    _checkDisclaimer();
  }

  // Check if disclaimer has been accepted
  Future<void> _checkDisclaimer() async {
    final prefs = await SharedPreferences.getInstance();
    final accepted = prefs.getBool("disclaimerAccepted") ?? false;

    // Show dialog only if disclaimer is not accepted
    if (!accepted) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (_) => const DisclaimerDialog(),
        ).then((_) async {
          // Once the dialog is closed, set the disclaimer as accepted
          final prefs = await SharedPreferences.getInstance();
          prefs.setBool("disclaimerAccepted", true);

          // Navigate to MainScreen after disclaimer acceptance
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const MainScreen()),
          );
        });
      });
    } else {
      setState(() {
        _isDisclaimerAccepted = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // Show loading indicator while waiting for disclaimer acceptance
    if (!_isDisclaimerAccepted) {
      return const Center(child: CircularProgressIndicator());
    }

    // Navigate to MainScreen if disclaimer is accepted
    return const MainScreen();
  }
}
import 'package:flutter/material.dart';
import '../utils/calculations.dart';

class MaterialScreen extends StatefulWidget {
  const MaterialScreen({super.key});

  @override
  State<MaterialScreen> createState() => _MaterialScreenState();
}

class _MaterialScreenState extends State<MaterialScreen> {
  final wallAreaController = TextEditingController();
  final brickRatioController = TextEditingController();
  double? brickCount;  // Change to double to match bricksNeeded return type
  bool isLoading = false;  // Loading state

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Material Estimator")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 20),
            _input("Wall Area (sq ft or sq m)", wallAreaController, Icons.crop_square),
            const SizedBox(height: 30),
            _input("Bricks per Unit Area", brickRatioController, Icons.rectangle),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: _calculate,
              child: isLoading
                  ? const CircularProgressIndicator(color: Colors.white, padding: EdgeInsets.all(10),)
                  : const Text("Calculate", style: TextStyle(height: 4, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 30),
            if (brickCount != null)
              Column(
                children: [
                  Text("Bricks Needed", textAlign: TextAlign.center, style: TextStyle(fontSize: 16)),
                  Text(
                    "${brickCount!.toStringAsFixed(0)} bricks",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.red),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  Widget _input(String label, TextEditingController controller, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }

  void _calculate() {
    if (wallAreaController.text.isEmpty || brickRatioController.text.isEmpty) {
      // Handle empty inputs gracefully
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill in all fields")),
      );
      return;
    }

    setState(() {
      isLoading = true;
    });

    // Perform calculation
    Future.delayed(const Duration(seconds: 1), () {
      setState(() {
        brickCount = bricksNeeded(
          double.parse(wallAreaController.text),  // Change to double.parse
          double.parse(brickRatioController.text),  // Change to double.parse
        );
        isLoading = false;
      });
    });
  }
}
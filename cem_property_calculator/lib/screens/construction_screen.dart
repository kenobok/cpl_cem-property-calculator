import 'package:flutter/material.dart';
import '../utils/calculations.dart';

class ConstructionScreen extends StatefulWidget {
  const ConstructionScreen({super.key});

  @override
  State<ConstructionScreen> createState() => _ConstructionScreenState();
}

class _ConstructionScreenState extends State<ConstructionScreen> {
  final areaController = TextEditingController();
  final costController = TextEditingController();
  double? result;
  bool isLoading = false;  // Loading state

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Construction Cost Estimator")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 20),
            _input("Area (sq ft or sq m)", areaController, Icons.home),
            const SizedBox(height: 30),
            _input("Cost per Unit Area (₦)", costController, Icons.attach_money),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: _calculate,
              child: isLoading
                  ? const CircularProgressIndicator(color: Colors.white, padding: EdgeInsets.all(10),)
                  : const Text("Calculate", style: TextStyle(height: 4, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 30),
            if (result != null)
              Column(
                children: [
                  Text("Total Construction Cost", textAlign: TextAlign.center, style: TextStyle(fontSize: 16)),
                  Text(
                    "₦${result!.toStringAsFixed(2)}",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.orange),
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
    if (areaController.text.isEmpty || costController.text.isEmpty) {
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
        result = constructionCost(
          double.parse(areaController.text),
          double.parse(costController.text),
        );
        isLoading = false;
      });
    });
  }
}
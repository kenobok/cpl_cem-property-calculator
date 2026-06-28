import 'package:flutter/material.dart';
import '../utils/calculations.dart';

class RoiScreen extends StatefulWidget {
  const RoiScreen({super.key});

  @override
  State<RoiScreen> createState() => _RoiScreenState();
}

class _RoiScreenState extends State<RoiScreen> {
  final purchaseController = TextEditingController();
  final rentController = TextEditingController();
  final expensesController = TextEditingController();
  double? result;
  bool isLoading = false;  // Loading state

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("ROI Calculator")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 20),
            _input("Purchase Price (₦)", purchaseController, Icons.attach_money),
            const SizedBox(height: 30),
            _input("Annual Rent (₦)", rentController, Icons.money),
            const SizedBox(height: 30),
            _input("Expenses (₦)", expensesController, Icons.account_balance_wallet),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: _calculate,
              child: isLoading
                  ? const CircularProgressIndicator(color: Colors.white, padding: EdgeInsets.all(10),)
                  : const Text("Calculate ROI", style: TextStyle(height: 4, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 30),
            if (result != null)
              Column(
                children: [
                  Text("ROI", textAlign: TextAlign.center, style: TextStyle(fontSize: 16)),
                  Text(
                    "${result!.toStringAsFixed(2)}%",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.green),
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
    if (purchaseController.text.isEmpty || rentController.text.isEmpty || expensesController.text.isEmpty) {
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
        result = roi(
          double.parse(purchaseController.text),
          double.parse(rentController.text),
          double.parse(expensesController.text),
        );
        isLoading = false;
      });
    });
  }
}
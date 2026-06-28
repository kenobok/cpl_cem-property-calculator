import 'package:flutter/material.dart';
import '../utils/calculations.dart';

class MortgageScreen extends StatefulWidget {
  const MortgageScreen({super.key});

  @override
  State<MortgageScreen> createState() => _MortgageScreenState();
}

class _MortgageScreenState extends State<MortgageScreen> {
  final loanController = TextEditingController();
  final rateController = TextEditingController();
  final yearsController = TextEditingController();
  double? result;
  bool isLoading = false; // Loading state

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Mortgage Calculator")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 20),
            _input("Loan Amount (₦)", loanController, Icons.monetization_on),
            const SizedBox(height: 30),
            _input("Interest Rate (%)", rateController, Icons.percent),
            const SizedBox(height: 30),
            _input("Years", yearsController, Icons.access_time),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: _calculate,
              child: isLoading
                  ? const CircularProgressIndicator(color: Colors.white, padding: EdgeInsets.all(10),)
                  : const Text("Calculate", style: TextStyle(height: 4, fontWeight: FontWeight.bold),),
            ),
            const SizedBox(height: 30),
            if (result != null)
              Column(
                children: [
                  Text("Monthly Payment", textAlign: TextAlign.center, style: TextStyle(fontSize: 16,)),
                  Text(
                    "₦${result!.toStringAsFixed(2)}",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.blue),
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
    if (loanController.text.isEmpty ||
        rateController.text.isEmpty ||
        yearsController.text.isEmpty) {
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
        result = mortgagePayment(
          double.parse(loanController.text),
          double.parse(rateController.text),
          int.parse(yearsController.text),
        );
        isLoading = false;
      });
    });
  }
}

import 'package:flutter/material.dart';
import 'mortgage_screen.dart';
import 'construction_screen.dart';
import 'roi_screen.dart';
import 'material_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: ListView(
        children: [
          SizedBox(height: 30,),
          _card(
            context, 
            'Mortgage Calculator', 
            const MortgageScreen(),
            Icons.monetization_on, 
            Colors.blue,
          ),
          _card(
            context, 
            'ROI Calculator', 
            const RoiScreen(),
            Icons.calculate, 
            Colors.green,
          ),
          _card(
            context, 
            'Construction Estimator', 
            const ConstructionScreen(),
            Icons.home_repair_service, 
            Colors.orange,
          ),
          _card(
            context, 
            'Material Estimator', 
            const MaterialScreen(),
            Icons.loupe, 
            Colors.red,
          ),
        ],
      ),
    );
  }

  Widget _card(BuildContext context, String title, Widget screen, IconData icon, Color color) {
    return InkWell(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => screen),
      ),
      child: Card(
        elevation: 5,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        margin: const EdgeInsets.symmetric(vertical: 8),
        child: Container(
          height: MediaQuery.of(context).size.height * 0.3, // 30% of screen height
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 40,
                color: color,
              ),
              const SizedBox(height: 16),
              Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
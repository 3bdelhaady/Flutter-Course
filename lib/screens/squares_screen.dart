import 'package:flutter/material.dart';

/// صفحة 5: مربع صغير جوه مربع كبير، والمربع كله على يمين الصفحة.
class SquaresScreen extends StatelessWidget {
  const SquaresScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Align(
        alignment: Alignment.centerRight,
        child: Container(
          width: 220,
          height: 220,
          color: const Color(0xFF1565C0),
          child: Center(
            child: Container(
              width: 110,
              height: 110,
              color: const Color(0xFFFFC107),
            ),
          ),
        ),
      ),
    );
  }
}

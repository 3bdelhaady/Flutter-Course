import 'package:flutter/material.dart';

import '../data/app_data.dart';

/// صفحة 1: بطاقة تعريفية للزمالك في نص الشاشة.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          // الكارت أبيض عشان خلفية صورة الشعار تندمج معاه من غير إطار.
          child: Card(
            color: Colors.white,
            elevation: 1,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(kZamalekLogoAsset, width: 150),
                  const SizedBox(height: 16),
                  const Text(
                    kZamalekName,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    kZamalekDescription,
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 14, height: 1.6),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

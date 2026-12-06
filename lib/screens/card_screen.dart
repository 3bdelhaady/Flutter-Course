import 'package:flutter/material.dart';

import '../data/app_data.dart';

/// صفحة 4: المطلوب في الكود:
/// Divider بمساحة رأسية 15 ومسافة 60 من اليمين واليسار،
/// وبطاقة فيها ListTile بأيقونة بريد وعنوان الإيميل.
class CardScreen extends StatelessWidget {
  const CardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Divider(height: 15, indent: 60, endIndent: 60),
            Card(
              child: ListTile(
                leading: Icon(Icons.email, size: 32),
                title: Text(kEmail),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

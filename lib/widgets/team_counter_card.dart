import 'package:flutter/material.dart';

/// كارت فريق واحد في العداد: الاسم، النقاط، وزرارين زيادة ونقصان.
class TeamCounterCard extends StatelessWidget {
  const TeamCounterCard({
    super.key,
    required this.name,
    required this.points,
    required this.color,
    required this.tint,
    required this.onAdd,
    required this.onRemove,
  });

  final String name;
  final int points;

  /// لون الفريق، بيستخدم في الاسم والرقم وزرار الزيادة.
  final Color color;

  /// لون فاتح من نفس اللون، لخلفية زرار النقصان.
  final Color tint;

  final VoidCallback onAdd;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              name,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              '$points',
              style: TextStyle(
                fontSize: 56,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton.filledTonal(
                  onPressed: onRemove,
                  icon: const Icon(Icons.remove),
                  tooltip: 'نقصان نقطة',
                  style: IconButton.styleFrom(
                    backgroundColor: tint,
                    foregroundColor: color,
                  ),
                ),
                const SizedBox(width: 8),
                IconButton.filled(
                  onPressed: onAdd,
                  icon: const Icon(Icons.add),
                  tooltip: 'زيادة نقطة',
                  style: IconButton.styleFrom(
                    backgroundColor: color,
                    foregroundColor: Colors.white,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

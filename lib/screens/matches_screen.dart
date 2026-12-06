import 'package:flutter/material.dart';

import '../data/app_data.dart';

/// لون المربع حسب نتيجة المباراة.
Color matchColor(MatchResult result) {
  switch (result) {
    case MatchResult.win:
      return const Color(0xFF2E7D32);
    case MatchResult.loss:
      return const Color(0xFFC62828);
    case MatchResult.draw:
      return const Color(0xFFFF8F00);
  }
}

/// صفحة 3: مباريات الزمالك في الدوري كمربعات ملونة،
/// والمفتاح تحت المربعات، والمحتوى كله في نص الصفحة.
class MatchesScreen extends StatelessWidget {
  const MatchesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'مباريات الزمالك في الدوري هذا الموسم',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final result in kLeagueResults)
                  _MatchSquare(result: result),
              ],
            ),
            const SizedBox(height: 24),
            const Divider(),
            const SizedBox(height: 8),
            const Center(
              child: Text(
                'المفتاح',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 8),
            const Wrap(
              spacing: 20,
              runSpacing: 8,
              alignment: WrapAlignment.center,
              children: [
                _LegendItem(color: Color(0xFF2E7D32), label: 'فوز'),
                _LegendItem(color: Color(0xFFC62828), label: 'خسارة'),
                _LegendItem(color: Color(0xFFFF8F00), label: 'تعادل'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// مربع واحد بيمثل مباراة، ولونه بيقول نتيجتها.
class _MatchSquare extends StatelessWidget {
  const _MatchSquare({required this.result});

  final MatchResult result;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: matchColor(result),
        borderRadius: const BorderRadius.all(Radius.circular(8)),
      ),
    );
  }
}

/// عنصر في مفتاح الرسمة: مربع صغير وجنبه النتيجة.
class _LegendItem extends StatelessWidget {
  const _LegendItem({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 16,
          height: 16,
          decoration: BoxDecoration(
            color: color,
            borderRadius: const BorderRadius.all(Radius.circular(4)),
          ),
        ),
        const SizedBox(width: 6),
        Text(label, style: const TextStyle(fontSize: 14)),
      ],
    );
  }
}

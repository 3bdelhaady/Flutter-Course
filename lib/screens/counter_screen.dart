import 'package:flutter/material.dart';

import '../widgets/team_counter_card.dart';

/// صفحة 2: عداد النقاط بين الأهلي والزمالك.
class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  int _ahlyPoints = 0;
  int _zamalekPoints = 0;

  void _changeAhly(int value) {
    setState(() => _ahlyPoints = (_ahlyPoints + value).clamp(0, 999));
  }

  void _changeZamalek(int value) {
    setState(() => _zamalekPoints = (_zamalekPoints + value).clamp(0, 999));
  }

  void _reset() {
    setState(() {
      _ahlyPoints = 0;
      _zamalekPoints = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Expanded(
            child: Center(
              child: Row(
                children: [
                  Expanded(
                    child: TeamCounterCard(
                      name: 'الأهلي',
                      points: _ahlyPoints,
                      color: const Color(0xFF455A64),
                      tint: const Color(0xFFE1E6E9),
                      onAdd: () => _changeAhly(1),
                      onRemove: () => _changeAhly(-1),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TeamCounterCard(
                      name: 'الزمالك',
                      points: _zamalekPoints,
                      color: const Color(0xFFC8102E),
                      tint: const Color(0xFFF9DDE2),
                      onAdd: () => _changeZamalek(1),
                      onRemove: () => _changeZamalek(-1),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: FilledButton.tonalIcon(
              onPressed: _reset,
              icon: const Icon(Icons.refresh),
              label: const Text('تصفير النقاط'),
            ),
          ),
        ],
      ),
    );
  }
}

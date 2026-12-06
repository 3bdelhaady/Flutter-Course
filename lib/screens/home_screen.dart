import 'package:flutter/material.dart';

import 'card_screen.dart';
import 'counter_screen.dart';
import 'matches_screen.dart';
import 'profile_screen.dart';
import 'squares_screen.dart';

/// الشاشة الرئيسية: شريط ناف بار بخمسة أرقام،
/// كل رقم بيفتح صفحة مختلفة، من الأسهل للأصعب.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  static const List<Widget> _screens = [
    CardScreen(),
    SquaresScreen(),
    ProfileScreen(),
    MatchesScreen(),
    CounterScreen(),
  ];

  static const List<String> _titles = [
    'بطاقة البريد',
    'مربع داخل مربع',
    'بطاقة الزمالك',
    'المباريات',
    'عداد النقاط',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(_titles[_selectedIndex]),
      ),
      // IndexedStack بيعرض صفحة واحدة بس، وبيسيب حالة الباقي محفوظة
      // (نقاط العداد مثلًا ما بتضيعش لما تتنقل بين الصفحات).
      body: IndexedStack(index: _selectedIndex, children: _screens),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) =>
            setState(() => _selectedIndex = index),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.looks_one), label: 'البطاقة'),
          NavigationDestination(icon: Icon(Icons.looks_two), label: 'المربع'),
          NavigationDestination(icon: Icon(Icons.looks_3), label: 'الزمالك'),
          NavigationDestination(icon: Icon(Icons.looks_4), label: 'المباريات'),
          NavigationDestination(icon: Icon(Icons.looks_5), label: 'العداد'),
        ],
      ),
    );
  }
}

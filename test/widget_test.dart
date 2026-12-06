import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:zamalek_app/main.dart';

void main() {
  testWidgets('التطبيق بيفتح على صفحة البطاقة', (WidgetTester tester) async {
    await tester.pumpWidget(const ZamalekApp());

    expect(find.text('بطاقة البريد'), findsOneWidget);
    expect(find.byIcon(Icons.email), findsOneWidget);
  });

  testWidgets('شريط الناف بار بينقل بين الخمس صفحات', (WidgetTester tester) async {
    await tester.pumpWidget(const ZamalekApp());

    await tester.tap(find.text('المربع'));
    await tester.pumpAndSettle();
    expect(find.text('مربع داخل مربع'), findsOneWidget);

    await tester.tap(find.text('الزمالك'));
    await tester.pumpAndSettle();
    expect(find.text('نادي الزمالك'), findsOneWidget);

    await tester.tap(find.text('المباريات'));
    await tester.pumpAndSettle();
    expect(find.text('مباريات الزمالك في الدوري هذا الموسم'), findsOneWidget);

    await tester.tap(find.text('العداد'));
    await tester.pumpAndSettle();
    expect(find.text('عداد النقاط'), findsOneWidget);
  });
}

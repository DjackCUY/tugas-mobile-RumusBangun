import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:rumus_ruang/main.dart';

void main() {
  testWidgets('Volume app renders main tabs and can switch tab', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const VolumeApp());
    await tester.pumpAndSettle();

    expect(find.text('Volume Bangun Ruang'), findsOneWidget);
    expect(find.widgetWithText(Tab, 'Kubus'), findsOneWidget);
    expect(find.widgetWithText(Tab, 'Tabung'), findsOneWidget);
    expect(find.widgetWithText(Tab, 'Kerucut'), findsOneWidget);
    expect(find.text('Hitung Volume'), findsOneWidget);

    await tester.tap(find.text('Tabung'));
    await tester.pumpAndSettle();

    expect(find.text('V = pi x r x r x t'), findsOneWidget);
    expect(find.text('Jari-jari alas (r)'), findsOneWidget);
    expect(find.text('Tinggi (t)'), findsOneWidget);
  });
}

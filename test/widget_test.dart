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

  testWidgets('Cube volume calculation shows computed result', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const VolumeApp());
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(const Key('cubeSideInput')), '4');
    await tester.tap(find.byKey(const Key('cubeCalcButton')));
    await tester.pumpAndSettle();

    expect(find.text('Volume kubus = 64 cm³'), findsOneWidget);
  });

  testWidgets('Cube calculation shows error for invalid input', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const VolumeApp());
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(const Key('cubeSideInput')), '0');
    await tester.tap(find.byKey(const Key('cubeCalcButton')));
    await tester.pumpAndSettle();

    expect(
      find.text('Masukkan nilai sisi yang valid (lebih dari 0).'),
      findsOneWidget,
    );
  });

  testWidgets('Cylinder volume calculation shows computed result', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const VolumeApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Tabung'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(const Key('cylinderRadiusInput')), '2');
    await tester.enterText(find.byKey(const Key('cylinderHeightInput')), '3');
    await tester.tap(find.byKey(const Key('cylinderCalcButton')));
    await tester.pumpAndSettle();

    expect(find.text('Volume tabung = 37.699 cm³'), findsOneWidget);
  });

  testWidgets('Cylinder calculation shows error for invalid input', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const VolumeApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Tabung'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(const Key('cylinderRadiusInput')), '4');
    await tester.enterText(find.byKey(const Key('cylinderHeightInput')), '0');
    await tester.tap(find.byKey(const Key('cylinderCalcButton')));
    await tester.pumpAndSettle();

    expect(
      find.text(
        'Masukkan nilai jari-jari dan tinggi yang valid (lebih dari 0).',
      ),
      findsOneWidget,
    );
  });

  testWidgets('Cone volume calculation shows computed result', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const VolumeApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Kerucut'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(const Key('coneRadiusInput')), '2');
    await tester.enterText(find.byKey(const Key('coneHeightInput')), '3');
    await tester.tap(find.byKey(const Key('coneCalcButton')));
    await tester.pumpAndSettle();

    expect(find.text('Volume kerucut = 12.566 cm³'), findsOneWidget);
  });

  testWidgets('Cone calculation shows error for invalid input', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const VolumeApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Kerucut'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(const Key('coneRadiusInput')), '-1');
    await tester.enterText(find.byKey(const Key('coneHeightInput')), '5');
    await tester.tap(find.byKey(const Key('coneCalcButton')));
    await tester.pumpAndSettle();

    expect(
      find.text(
        'Masukkan nilai jari-jari dan tinggi yang valid (lebih dari 0).',
      ),
      findsOneWidget,
    );
  });
}

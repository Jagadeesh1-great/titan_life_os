import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:titan_life_os/app/app.dart';

void _setSize(WidgetTester tester, Size size) {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
}

void main() {
  testWidgets('app starts on Home with a bottom navigation bar on phones', (tester) async {
    _setSize(tester, const Size(420, 900));
    await tester.pumpWidget(const TitanApp());
    await tester.pumpAndSettle();

    expect(find.text('Titan Life OS'), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.byType(NavigationRail), findsNothing);
  });

  testWidgets('tapping Exercises opens the library', (tester) async {
    _setSize(tester, const Size(420, 900));
    await tester.pumpWidget(const TitanApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Exercises'));
    await tester.pumpAndSettle();

    expect(find.text('Exercise Library & Anatomy'), findsOneWidget);
    expect(find.byType(TextField), findsOneWidget);
  });

  testWidgets('wide screens use a navigation rail instead', (tester) async {
    _setSize(tester, const Size(1200, 800));
    await tester.pumpWidget(const TitanApp());
    await tester.pumpAndSettle();

    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);
  });
}

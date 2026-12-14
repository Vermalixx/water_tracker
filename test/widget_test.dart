import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:water_tracker/main.dart';

void main() {
  testWidgets('Трекер воды добавляет и убирает стакан', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('AquaDay — трекер воды'), findsOneWidget);
    expect(find.text('0'), findsOneWidget);

    await tester.tap(find.text('Добавить'));
    await tester.pump();

    expect(find.text('1'), findsOneWidget);

    await tester.tap(find.text('Убрать'));
    await tester.pump();

    expect(find.text('0'), findsOneWidget);
  });
}

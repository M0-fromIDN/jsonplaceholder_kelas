import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:jsonplaceholder_kelas/main.dart';

void main() {
  testWidgets('app displays the JSONPlaceholder explorer navigation',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.byType(MaterialApp), findsOneWidget);
    expect(find.text('JSONPlaceholder'), findsOneWidget);
    expect(find.text('Posts'), findsWidgets);
    await tester.tap(find.byIcon(Icons.chat_bubble_outline));
    await tester.pump();
    expect(find.text('Comments'), findsWidgets);
  });
}

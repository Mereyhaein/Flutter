import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:warmup3_form/main.dart';

void main() {
  testWidgets('Form displays validation errors', (tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('Submit'));
    await tester.pump();

    expect(find.text('Name is required'), findsOneWidget);
    expect(find.text('Email is required'), findsOneWidget);
  });

  testWidgets('Valid form shows saved message', (tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.enterText(find.byKey(const Key('nameField')), 'Alice');

    await tester.enterText(
      find.byKey(const Key('emailField')),
      'alice@example.com',
    );

    await tester.tap(find.text('Submit'));
    await tester.pump();

    expect(find.text('Saved: Alice (alice@example.com)'), findsOneWidget);
  });
}

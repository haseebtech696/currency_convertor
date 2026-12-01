// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:currency_converter/main.dart';

void main() {
  testWidgets('Currency converter UI test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that title and convert button exist.
    expect(find.text('Currency Converter'), findsOneWidget);
    expect(find.text('Convert Currency'), findsOneWidget);
    expect(find.byType(TextField), findsOneWidget);
  });
}

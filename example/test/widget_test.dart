import 'package:example/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('App renders', (WidgetTester tester) async {
    await tester.pumpWidget(const WebifyExampleApp());
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}

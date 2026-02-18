import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:webify_toolkit/webify.dart';

void main() {
  group('SeoText', () {
    testWidgets('renders text content', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: Scaffold(body: SeoText('Hello World'))),
      );

      expect(find.text('Hello World'), findsOneWidget);
    });

    testWidgets('heading has header semantics', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: Scaffold(body: SeoText.heading('Main Title'))),
      );

      // Find the SeoText widget and check it wraps with header Semantics
      final seoText = tester.widget<SeoText>(find.byType(SeoText));
      expect(seoText.text, 'Main Title');
      expect(seoText.htmlTag, 'h1');

      // Verify Semantics is present with header=true
      // by finding the Semantics that is a direct child of SeoText
      final semanticsFinder = find.descendant(
        of: find.byType(SeoText),
        matching: find.byWidgetPredicate(
          (widget) => widget is Semantics && widget.properties.header == true,
        ),
      );
      expect(semanticsFinder, findsOneWidget);
    });

    testWidgets('paragraph does not have header semantics', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: Scaffold(body: SeoText('Regular paragraph'))),
      );

      final seoText = tester.widget<SeoText>(find.byType(SeoText));
      expect(seoText.htmlTag, 'p');

      // Verify Semantics does NOT have header=true
      final headerSemantics = find.descendant(
        of: find.byType(SeoText),
        matching: find.byWidgetPredicate(
          (widget) => widget is Semantics && widget.properties.header == true,
        ),
      );
      expect(headerSemantics, findsNothing);
    });

    testWidgets('subheading has header semantics', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(body: SeoText.subheading('Sub Title')),
        ),
      );

      final seoText = tester.widget<SeoText>(find.byType(SeoText));
      expect(seoText.htmlTag, 'h2');

      final semanticsFinder = find.descendant(
        of: find.byType(SeoText),
        matching: find.byWidgetPredicate(
          (widget) => widget is Semantics && widget.properties.header == true,
        ),
      );
      expect(semanticsFinder, findsOneWidget);
    });

    testWidgets('applies text style', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: SeoText(
              'Styled Text',
              style: TextStyle(fontSize: 24, color: Colors.red),
            ),
          ),
        ),
      );

      final text = tester.widget<Text>(find.text('Styled Text'));
      expect(text.style?.fontSize, 24);
      expect(text.style?.color, Colors.red);
    });
  });
}

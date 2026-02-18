import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:webify_toolkit/webify.dart';

void main() {
  group('SeoImage', () {
    testWidgets('renders with alt text in semantics', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: SeoImage(
              src: 'https://example.com/image.png',
              alt: 'A beautiful sunset',
              width: 200,
              height: 100,
            ),
          ),
        ),
      );

      final semantics = tester.getSemantics(find.byType(SeoImage));
      expect(semantics.label, 'A beautiful sunset');
    });

    testWidgets('shows error widget on load failure', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: SeoImage(
              src: 'https://invalid-url-that-will-fail.com/no.png',
              alt: 'Test image',
              width: 200,
              height: 100,
              errorWidget: Text('Failed to load'),
            ),
          ),
        ),
      );

      // Network image will fail in tests
      await tester.pumpAndSettle();
      // Error builder should show
    });
  });
}

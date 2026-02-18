import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:webify_toolkit/webify.dart';

void main() {
  setUp(() {
    Webify.reset();
    Webify.initialize(config: const WebifyConfig(titleTemplate: '%s | Test'));
  });

  group('SeoPage', () {
    testWidgets('renders child widget', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: SeoPage(title: 'Test Page', child: Text('Hello World')),
        ),
      );

      expect(find.text('Hello World'), findsOneWidget);
    });

    testWidgets('updates meta on build', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: SeoPage(
            title: 'Test Page',
            description: 'Test description',
            child: Scaffold(body: Text('Content')),
          ),
        ),
      );

      expect(Webify.instance.currentTitle, 'Test Page | Test');
      expect(Webify.instance.currentMeta['description'], 'Test description');
    });

    testWidgets('tracks page view by default', (tester) async {
      final tracked = <String>[];

      Webify.reset();
      Webify.initialize(
        config: WebifyConfig(
          analyticsProviders: [
            CustomProvider(
              providerName: 'test',
              onPageView: (path, title, params) {
                tracked.add('$path:$title');
              },
            ),
          ],
        ),
      );

      await tester.pumpWidget(
        const MaterialApp(
          home: SeoPage(
            title: 'Track Me',
            canonicalUrl: '/tracked',
            child: Text('Content'),
          ),
        ),
      );

      expect(tracked.any((t) => t.contains('Track Me')), isTrue);
    });

    testWidgets('does not track when disabled', (tester) async {
      final tracked = <String>[];

      Webify.reset();
      Webify.initialize(
        config: WebifyConfig(
          analyticsProviders: [
            CustomProvider(
              providerName: 'test',
              onPageView: (path, title, params) {
                tracked.add(path);
              },
            ),
          ],
        ),
      );

      await tester.pumpWidget(
        const MaterialApp(
          home: SeoPage(
            title: 'No Track',
            trackPageView: false,
            child: Text('Content'),
          ),
        ),
      );

      expect(tracked, isEmpty);
    });
  });
}

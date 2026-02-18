import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:webify_toolkit/webify.dart';

void main() {
  setUp(() {
    Webify.reset();
    Webify.initialize(config: const WebifyConfig());
  });

  group('SeoRouteObserver', () {
    testWidgets('calls onRouteChanged on push', (tester) async {
      final routes = <String>[];

      await tester.pumpWidget(
        MaterialApp(
          navigatorObservers: [
            SeoRouteObserver(
              onRouteChanged: (route) => routes.add(route),
              autoTrackPageViews: false,
            ),
          ],
          initialRoute: '/',
          routes: {
            '/': (_) => Scaffold(
              body: Builder(
                builder: (context) => ElevatedButton(
                  onPressed: () => Navigator.pushNamed(context, '/second'),
                  child: const Text('Go'),
                ),
              ),
            ),
            '/second': (_) => const Scaffold(body: Text('Second')),
          },
        ),
      );

      // Initial route
      expect(routes, contains('/'));

      // Navigate
      await tester.tap(find.text('Go'));
      await tester.pumpAndSettle();

      expect(routes, contains('/second'));
    });

    testWidgets('calls onRouteChanged on pop', (tester) async {
      final routes = <String>[];

      await tester.pumpWidget(
        MaterialApp(
          navigatorObservers: [
            SeoRouteObserver(
              onRouteChanged: (route) => routes.add(route),
              autoTrackPageViews: false,
            ),
          ],
          initialRoute: '/',
          routes: {
            '/': (_) => Scaffold(
              body: Builder(
                builder: (context) => ElevatedButton(
                  onPressed: () => Navigator.pushNamed(context, '/second'),
                  child: const Text('Go'),
                ),
              ),
            ),
            '/second': (_) => Scaffold(
              body: Builder(
                builder: (context) => ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Back'),
                ),
              ),
            ),
          },
        ),
      );

      // Navigate forward
      await tester.tap(find.text('Go'));
      await tester.pumpAndSettle();

      routes.clear();

      // Navigate back
      await tester.tap(find.text('Back'));
      await tester.pumpAndSettle();

      expect(routes, contains('/'));
    });
  });
}

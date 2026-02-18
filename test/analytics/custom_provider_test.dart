import 'package:flutter_test/flutter_test.dart';
import 'package:webify_toolkit/webify.dart';

void main() {
  group('CustomProvider', () {
    test('calls onInitialize', () {
      var called = false;
      final provider = CustomProvider(
        providerName: 'test',
        onInitialize: () => called = true,
      );

      provider.initialize();
      expect(called, isTrue);
    });

    test('calls onPageView with correct params', () {
      String? receivedPath;
      String? receivedTitle;

      final provider = CustomProvider(
        providerName: 'test',
        onPageView: (path, title, params) {
          receivedPath = path;
          receivedTitle = title;
        },
      );

      provider.trackPageView(path: '/test', title: 'Test Page');

      expect(receivedPath, '/test');
      expect(receivedTitle, 'Test Page');
    });

    test('calls onEvent with correct params', () {
      String? receivedName;
      Map<String, dynamic>? receivedParams;

      final provider = CustomProvider(
        providerName: 'test',
        onEvent: (name, params) {
          receivedName = name;
          receivedParams = params;
        },
      );

      provider.trackEvent(
        name: 'button_click',
        parameters: {'button_id': 'signup'},
      );

      expect(receivedName, 'button_click');
      expect(receivedParams?['button_id'], 'signup');
    });

    test('name returns providerName', () {
      final provider = CustomProvider(providerName: 'my_analytics');
      expect(provider.name, 'my_analytics');
    });

    test('handles null callbacks gracefully', () {
      final provider = CustomProvider(providerName: 'empty');

      // Should not throw
      provider.initialize();
      provider.trackPageView(path: '/');
      provider.trackEvent(name: 'test');
      provider.dispose();
    });
  });
}

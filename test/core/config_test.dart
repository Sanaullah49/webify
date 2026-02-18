import 'package:flutter_test/flutter_test.dart';
import 'package:webify_toolkit/webify.dart';

void main() {
  group('WebifyConfig', () {
    test('default values', () {
      const config = WebifyConfig();

      expect(config.baseUrl, isNull);
      expect(config.defaultTitle, isNull);
      expect(config.titleTemplate, isNull);
      expect(config.defaultDescription, isNull);
      expect(config.defaultOgImage, isNull);
      expect(config.twitterSite, isNull);
      expect(config.locale, isNull);
      expect(config.defaultOrganization, isNull);
      expect(config.analyticsProviders, isEmpty);
      expect(config.enableNoscriptFallback, isTrue);
      expect(config.debugMode, isFalse);
      expect(config.defaultRobots, isNull);
    });

    test('copyWith creates copy with overridden values', () {
      const original = WebifyConfig(
        baseUrl: 'https://original.com',
        defaultTitle: 'Original',
        debugMode: false,
      );

      final copy = original.copyWith(defaultTitle: 'Modified', debugMode: true);

      expect(copy.baseUrl, 'https://original.com');
      expect(copy.defaultTitle, 'Modified');
      expect(copy.debugMode, isTrue);
    });

    test('copyWith preserves unset values', () {
      const original = WebifyConfig(
        baseUrl: 'https://example.com',
        twitterSite: '@example',
        locale: 'en_US',
      );

      final copy = original.copyWith(baseUrl: 'https://new.com');

      expect(copy.baseUrl, 'https://new.com');
      expect(copy.twitterSite, '@example');
      expect(copy.locale, 'en_US');
    });
  });
}

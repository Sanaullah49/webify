import 'package:flutter_test/flutter_test.dart';
import 'package:webify_toolkit/webify.dart';

void main() {
  setUp(() {
    // Reset singleton before each test
    Webify.reset();
  });

  group('Webify initialization', () {
    test('isInitialized returns false before initialize', () {
      expect(Webify.isInitialized, isFalse);
    });

    test('initialize creates singleton', () {
      Webify.initialize(config: const WebifyConfig());
      expect(Webify.isInitialized, isTrue);
    });

    test('instance returns after initialization', () {
      Webify.initialize(config: const WebifyConfig());
      expect(Webify.instance, isNotNull);
    });

    test('instance throws before initialization', () {
      expect(() => Webify.instance, throwsA(isA<AssertionError>()));
    });

    test('config is stored correctly', () {
      Webify.initialize(
        config: const WebifyConfig(
          baseUrl: 'https://example.com',
          defaultTitle: 'Test App',
          titleTemplate: '%s | Test App',
        ),
      );

      expect(Webify.instance.config.baseUrl, 'https://example.com');
      expect(Webify.instance.config.defaultTitle, 'Test App');
      expect(Webify.instance.config.titleTemplate, '%s | Test App');
    });

    test('reset clears the instance', () {
      Webify.initialize(config: const WebifyConfig());
      expect(Webify.isInitialized, isTrue);

      Webify.reset();
      expect(Webify.isInitialized, isFalse);
    });
  });

  group('Webify.updateMeta', () {
    setUp(() {
      Webify.initialize(config: const WebifyConfig(titleTemplate: '%s | Test'));
    });

    test('stores current title', () {
      Webify.instance.updateMeta(title: 'Hello');
      expect(Webify.instance.currentTitle, 'Hello | Test');
    });

    test('stores current meta', () {
      Webify.instance.updateMeta(
        title: 'Page',
        description: 'A description',
        keywords: 'flutter, seo',
      );

      expect(Webify.instance.currentMeta['description'], 'A description');
      expect(Webify.instance.currentMeta['keywords'], 'flutter, seo');
    });

    test('title template applies correctly', () {
      Webify.instance.updateMeta(title: 'About');
      expect(Webify.instance.currentTitle, 'About | Test');
    });

    test('custom meta tags are stored', () {
      Webify.instance.updateMeta(
        customMeta: {'author': 'Sana'},
        customPropertyMeta: {'og:locale': 'en_US'},
      );

      expect(Webify.instance.currentMeta['author'], 'Sana');
      expect(Webify.instance.currentMeta['og:locale'], 'en_US');
    });
  });

  group('Webify platform', () {
    setUp(() {
      Webify.initialize(config: const WebifyConfig());
    });

    test('platform is not web in tests', () {
      // Tests run in Dart VM, not in browser
      expect(Webify.instance.platform.isWeb, isFalse);
    });

    test('renderer type is notWeb in tests', () {
      expect(Webify.instance.platform.rendererType, RendererType.notWeb);
    });

    test('platform operations are safe no-ops', () {
      // These should not throw on non-web platform
      Webify.instance.platform.setTitle('Test');
      Webify.instance.platform.setMetaTag('test', 'value');
      Webify.instance.platform.setPropertyMetaTag('og:test', 'value');
      Webify.instance.platform.setCanonicalUrl('https://example.com');
      Webify.instance.platform.injectJsonLd('{"@type":"Thing"}');
      Webify.instance.platform.injectNoscriptContent('<h1>Test</h1>');
      Webify.instance.platform.removeMetaTag('test');
      Webify.instance.platform.removeJsonLd(type: 'Thing');
    });
  });

  group('Webify analytics', () {
    test('trackPageView works with no providers', () {
      Webify.initialize(config: const WebifyConfig());

      // Should not throw
      Webify.instance.trackPageView(path: '/test', title: 'Test');
    });

    test('trackPageView calls all providers', () {
      final events = <String>[];

      Webify.initialize(
        config: WebifyConfig(
          analyticsProviders: [
            CustomProvider(
              providerName: 'test1',
              onPageView: (path, title, params) {
                events.add('test1:$path');
              },
            ),
            CustomProvider(
              providerName: 'test2',
              onPageView: (path, title, params) {
                events.add('test2:$path');
              },
            ),
          ],
        ),
      );

      Webify.instance.trackPageView(path: '/hello');

      expect(events, ['test1:/hello', 'test2:/hello']);
    });

    test('trackEvent calls all providers', () {
      final events = <String>[];

      Webify.initialize(
        config: WebifyConfig(
          analyticsProviders: [
            CustomProvider(
              providerName: 'test',
              onEvent: (name, params) {
                events.add(name);
              },
            ),
          ],
        ),
      );

      Webify.instance.trackEvent(name: 'click_button');
      Webify.instance.trackEvent(name: 'sign_up');

      expect(events, ['click_button', 'sign_up']);
    });
  });

  group('NoscriptLink', () {
    test('basic creation', () {
      const link = NoscriptLink(href: '/about', text: 'About');
      expect(link.href, '/about');
      expect(link.text, 'About');
      expect(link.ariaLabel, isNull);
      expect(link.rel, isNull);
    });

    test('creation with all fields', () {
      const link = NoscriptLink(
        href: 'https://external.com',
        text: 'External',
        ariaLabel: 'Visit external site',
        rel: 'noopener noreferrer',
      );
      expect(link.ariaLabel, 'Visit external site');
      expect(link.rel, 'noopener noreferrer');
    });
  });
}

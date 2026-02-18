import 'package:flutter_test/flutter_test.dart';
import 'package:webify_toolkit/webify.dart';

void main() {
  group('HtmlShellGenerator', () {
    test('generates HTML with meta tags', () {
      final generator = HtmlShellGenerator(baseUrl: 'https://example.com');

      generator.addPage(
        path: '/',
        title: 'Home Page',
        description: 'Welcome to our site',
        ogImage: 'https://example.com/og.png',
      );

      final shells = generator.generate();

      expect(shells.containsKey('/'), isTrue);

      final html = shells['/']!;
      expect(html, contains('<!DOCTYPE html>'));
      expect(html, contains('<title>Home Page</title>'));
      expect(html, contains('content="Welcome to our site"'));
      expect(html, contains('og:image'));
      expect(html, contains('og.png'));
      expect(html, contains('rel="canonical"'));
      expect(html, contains('twitter:card'));
    });

    test('generates multiple pages', () {
      final generator = HtmlShellGenerator(baseUrl: 'https://example.com');

      generator.addPage(path: '/', title: 'Home');
      generator.addPage(path: '/about', title: 'About');
      generator.addPage(path: '/contact', title: 'Contact');

      final shells = generator.generate();

      expect(shells.length, 3);
      expect(shells['/'], contains('Home'));
      expect(shells['/about'], contains('About'));
      expect(shells['/contact'], contains('Contact'));
    });

    test('includes JSON-LD when provided', () {
      final generator = HtmlShellGenerator(baseUrl: 'https://example.com');

      generator.addPage(
        path: '/',
        title: 'Home',
        jsonLd: '{"@context":"https://schema.org","@type":"WebSite"}',
      );

      final shells = generator.generate();
      expect(shells['/'], contains('application/ld+json'));
      expect(shells['/'], contains('WebSite'));
    });

    test('includes noscript content', () {
      final generator = HtmlShellGenerator(baseUrl: 'https://example.com');

      generator.addPage(
        path: '/',
        title: 'Home',
        noscriptContent: '<h1>Welcome</h1><p>Enable JS</p>',
      );

      final shells = generator.generate();
      expect(shells['/'], contains('<noscript>'));
      expect(shells['/'], contains('Welcome'));
    });

    test('canonical URL uses provided value', () {
      final generator = HtmlShellGenerator(baseUrl: 'https://example.com');

      generator.addPage(
        path: '/old-path',
        title: 'Page',
        canonicalUrl: 'https://example.com/new-path',
      );

      final shells = generator.generate();
      expect(shells['/old-path'], contains('https://example.com/new-path'));
    });
  });
}

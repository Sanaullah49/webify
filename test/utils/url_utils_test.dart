import 'package:flutter_test/flutter_test.dart';
import 'package:webify_toolkit/webify.dart';

void main() {
  group('UrlUtils', () {
    test('normalize removes trailing slash', () {
      expect(UrlUtils.normalize('https://example.com/'), 'https://example.com');
    });

    test('normalize preserves root slash', () {
      expect(UrlUtils.normalize('/'), '/');
    });

    test('normalize removes fragment', () {
      expect(
        UrlUtils.normalize('https://example.com/page#section'),
        'https://example.com/page',
      );
    });

    test('normalize trims whitespace', () {
      expect(
        UrlUtils.normalize('  https://example.com  '),
        'https://example.com',
      );
    });

    test('join combines base and path', () {
      expect(
        UrlUtils.join('https://example.com', '/about'),
        'https://example.com/about',
      );
    });

    test('join handles trailing slash on base', () {
      expect(
        UrlUtils.join('https://example.com/', '/about'),
        'https://example.com/about',
      );
    });

    test('join handles missing leading slash on path', () {
      expect(
        UrlUtils.join('https://example.com', 'about'),
        'https://example.com/about',
      );
    });

    test('isAbsolute detects http URLs', () {
      expect(UrlUtils.isAbsolute('https://example.com'), isTrue);
      expect(UrlUtils.isAbsolute('http://example.com'), isTrue);
      expect(UrlUtils.isAbsolute('/about'), isFalse);
      expect(UrlUtils.isAbsolute('about'), isFalse);
    });

    test('extractPath gets path from URL', () {
      expect(
        UrlUtils.extractPath('https://example.com/products/123'),
        '/products/123',
      );
    });

    test('makeAbsolute converts relative to absolute', () {
      expect(
        UrlUtils.makeAbsolute('/about', 'https://example.com'),
        'https://example.com/about',
      );
    });

    test('makeAbsolute preserves absolute URLs', () {
      expect(
        UrlUtils.makeAbsolute('https://other.com/page', 'https://example.com'),
        'https://other.com/page',
      );
    });

    test('slugify creates URL-friendly strings', () {
      expect(UrlUtils.slugify('Hello World!'), 'hello-world');
      expect(UrlUtils.slugify('Flutter & Dart'), 'flutter-dart');
      expect(UrlUtils.slugify('  Spaces  '), 'spaces');
      expect(UrlUtils.slugify('My Cool Page!!!'), 'my-cool-page');
      expect(UrlUtils.slugify('---leading---'), 'leading');
      expect(UrlUtils.slugify('UPPER CASE'), 'upper-case');
    });
  });
}

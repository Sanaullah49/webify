import 'package:flutter_test/flutter_test.dart';
import 'package:webify_toolkit/webify.dart';

void main() {
  group('HtmlSanitizer', () {
    test('escape handles special characters', () {
      expect(HtmlSanitizer.escape('<script>'), '&lt;script&gt;');
      expect(HtmlSanitizer.escape('"hello"'), '&quot;hello&quot;');
      expect(HtmlSanitizer.escape("it's"), 'it&#x27;s');
      expect(HtmlSanitizer.escape('a & b'), 'a &amp; b');
    });

    test('stripTags removes HTML', () {
      expect(
        HtmlSanitizer.stripTags('<p>Hello <b>World</b></p>'),
        'Hello World',
      );
    });

    test('truncate adds ellipsis', () {
      expect(HtmlSanitizer.truncate('Hello World', 8), 'Hello...');
    });

    test('truncate preserves short strings', () {
      expect(HtmlSanitizer.truncate('Hello', 10), 'Hello');
    });

    test('sanitizeDescription strips and truncates', () {
      final longText = 'A' * 200;
      final result = HtmlSanitizer.sanitizeDescription(longText);
      expect(result.length, 160);
      expect(result.endsWith('...'), isTrue);
    });

    test('sanitizeTitle truncates at 60', () {
      final longTitle = 'A' * 100;
      final result = HtmlSanitizer.sanitizeTitle(longTitle);
      expect(result.length, 60);
    });
  });
}

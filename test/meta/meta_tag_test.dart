import 'package:flutter_test/flutter_test.dart';
import 'package:webify_toolkit/webify.dart';

void main() {
  group('MetaTag', () {
    test('name constructor', () {
      const tag = MetaTag.name(name: 'description', content: 'Hello');
      expect(tag.name, 'description');
      expect(tag.content, 'Hello');
      expect(tag.property, isNull);
      expect(tag.key, 'description');
    });

    test('property constructor', () {
      const tag = MetaTag.property(property: 'og:title', content: 'Title');
      expect(tag.property, 'og:title');
      expect(tag.name, isNull);
      expect(tag.key, 'og:title');
    });

    test('httpEquiv constructor', () {
      const tag = MetaTag.httpEquiv(
        httpEquiv: 'Content-Type',
        content: 'text/html; charset=utf-8',
      );
      expect(tag.httpEquiv, 'Content-Type');
      expect(tag.key, 'Content-Type');
    });

    test('equality', () {
      const tag1 = MetaTag.name(name: 'test', content: 'value');
      const tag2 = MetaTag.name(name: 'test', content: 'value');
      const tag3 = MetaTag.name(name: 'test', content: 'different');

      expect(tag1, equals(tag2));
      expect(tag1, isNot(equals(tag3)));
    });

    test('toString produces HTML-like output', () {
      const tag = MetaTag.name(name: 'robots', content: 'noindex');
      expect(tag.toString(), contains('meta'));
      expect(tag.toString(), contains('robots'));
      expect(tag.toString(), contains('noindex'));
    });
  });

  group('OgTags', () {
    test('toMap includes set values', () {
      const og = OgTags(
        title: 'Test',
        description: 'Description',
        image: 'https://test.com/img.png',
        type: OgType.article,
      );

      final map = og.toMap();
      expect(map['og:title'], 'Test');
      expect(map['og:description'], 'Description');
      expect(map['og:image'], 'https://test.com/img.png');
      expect(map['og:type'], 'article');
    });

    test('toMap omits null values', () {
      const og = OgTags(title: 'Test');
      final map = og.toMap();

      expect(map.containsKey('og:title'), isTrue);
      expect(map.containsKey('og:description'), isFalse);
      expect(map.containsKey('og:image'), isFalse);
    });
  });

  group('TwitterCardConfig', () {
    test('toMap includes all values', () {
      const tc = TwitterCardConfig(
        card: TwitterCardType.summaryLargeImage,
        title: 'Test',
        site: '@test',
        creator: '@author',
      );

      final map = tc.toMap();
      expect(map['twitter:card'], 'summary_large_image');
      expect(map['twitter:title'], 'Test');
      expect(map['twitter:site'], '@test');
      expect(map['twitter:creator'], '@author');
    });

    test('default card type is summaryLargeImage', () {
      const tc = TwitterCardConfig(title: 'Test');
      final map = tc.toMap();
      expect(map['twitter:card'], 'summary_large_image');
    });
  });
}

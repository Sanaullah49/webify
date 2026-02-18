import 'package:flutter_test/flutter_test.dart';
import 'package:webify_toolkit/webify.dart';

void main() {
  setUp(() {
    Webify.reset();
    Webify.initialize(config: const WebifyConfig());
  });

  group('SocialPreview', () {
    test('apply does not throw', () {
      // On non-web platform, meta tags are no-ops
      // but the method should not throw
      SocialPreview.apply(
        title: 'Test Title',
        description: 'Test Description',
        imageUrl: 'https://example.com/image.png',
        url: 'https://example.com/page',
        siteName: 'Test Site',
      );
    });

    test('recommendedImageSpec returns specs for all platforms', () {
      for (final platform in SocialPlatform.values) {
        final spec = SocialPreview.recommendedImageSpec(platform);
        expect(spec.width, greaterThan(0));
        expect(spec.height, greaterThan(0));
        expect(spec.formats, isNotEmpty);
      }
    });

    test('Facebook spec is 1200x630', () {
      final spec = SocialPreview.recommendedImageSpec(SocialPlatform.facebook);
      expect(spec.width, 1200);
      expect(spec.height, 630);
    });

    test('Pinterest spec is portrait', () {
      final spec = SocialPreview.recommendedImageSpec(SocialPlatform.pinterest);
      expect(spec.height, greaterThan(spec.width));
    });
  });
}

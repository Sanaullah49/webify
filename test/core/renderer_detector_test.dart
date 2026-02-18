import 'package:flutter_test/flutter_test.dart';
import 'package:webify_toolkit/webify.dart';

void main() {
  setUp(() => Webify.reset());

  group('RendererDetector', () {
    test('reports notWeb in tests', () {
      Webify.initialize(config: const WebifyConfig());
      expect(RendererDetector.isWeb, isFalse);
      expect(RendererDetector.isCanvasKit, isFalse);
      expect(RendererDetector.isHtmlRenderer, isFalse);
      expect(RendererDetector.current, RendererType.notWeb);
    });

    test('seoImplications returns non-empty string', () {
      Webify.initialize(config: const WebifyConfig());
      expect(RendererDetector.seoImplications, isNotEmpty);
      expect(RendererDetector.seoImplications, contains('Not running on web'));
    });
  });
}

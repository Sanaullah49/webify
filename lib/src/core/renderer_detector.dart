import 'platform/platform_interface.dart';
import 'webify_controller.dart';

/// Utility to detect and provide information about the Flutter Web renderer.
///
/// This is useful because CanvasKit renders everything to a <canvas> element
/// which is completely invisible to search engines, while the HTML renderer
/// uses actual DOM elements that are partially visible.
class RendererDetector {
  const RendererDetector._();

  /// Get the current renderer type
  static RendererType get current => Webify.instance.platform.rendererType;

  /// Whether the current renderer is CanvasKit (Skia-based)
  static bool get isCanvasKit => current == RendererType.canvasKit;

  /// Whether the current renderer is the HTML renderer
  static bool get isHtmlRenderer => current == RendererType.html;

  /// Whether we're running on web at all
  static bool get isWeb => current != RendererType.notWeb;

  /// Get a human-readable description of SEO implications
  static String get seoImplications {
    switch (current) {
      case RendererType.canvasKit:
        return 'CanvasKit renderer detected. All visual content is rendered '
            'to <canvas> and is invisible to search engine crawlers. '
            'webify meta tags, JSON-LD, and noscript fallbacks are essential.';
      case RendererType.html:
        return 'HTML renderer detected. DOM elements are partially visible '
            'to crawlers. webify meta tags and JSON-LD will enhance SEO.';
      case RendererType.unknown:
        return 'Could not detect renderer type. Using webify is recommended '
            'for maximum SEO coverage.';
      case RendererType.notWeb:
        return 'Not running on web. SEO features are no-ops.';
    }
  }
}

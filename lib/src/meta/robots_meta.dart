import '../core/webify_controller.dart';

/// Manages per-page robots meta directives.
///
/// Controls how search engines index and follow links on each page.
///
/// ```dart
/// // Allow indexing and following
/// RobotsMeta.set(index: true, follow: true);
///
/// // Prevent indexing but allow following links
/// RobotsMeta.set(index: false, follow: true);
///
/// // Full control
/// RobotsMeta.setDirective('noindex, nofollow, noarchive, nosnippet');
/// ```
///
/// See: https://developers.google.com/search/docs/crawling-indexing/robots-meta-tag
class RobotsMeta {
  const RobotsMeta._();

  /// Set robots directive using boolean flags
  static void set({
    bool index = true,
    bool follow = true,
    bool archive = true,
    bool snippet = true,
    bool imageIndex = true,
    int? maxSnippet,
    int? maxImagePreview,
    int? maxVideoPreview,
  }) {
    if (!Webify.isInitialized) return;

    final directives = <String>[];

    directives.add(index ? 'index' : 'noindex');
    directives.add(follow ? 'follow' : 'nofollow');

    if (!archive) directives.add('noarchive');
    if (!snippet) directives.add('nosnippet');
    if (!imageIndex) directives.add('noimageindex');

    if (maxSnippet != null) directives.add('max-snippet:$maxSnippet');
    if (maxImagePreview != null) {
      directives.add('max-image-preview:${_imagePreviewSize(maxImagePreview)}');
    }
    if (maxVideoPreview != null) {
      directives.add('max-video-preview:$maxVideoPreview');
    }

    setDirective(directives.join(', '));
  }

  /// Set a raw robots directive string
  static void setDirective(String directive) {
    if (!Webify.isInitialized) return;
    Webify.instance.platform.setMetaTag('robots', directive);
  }

  /// Set robots directive for a specific bot
  ///
  /// ```dart
  /// RobotsMeta.setForBot('googlebot', 'noindex');
  /// RobotsMeta.setForBot('bingbot', 'nofollow');
  /// ```
  static void setForBot(String botName, String directive) {
    if (!Webify.isInitialized) return;
    Webify.instance.platform.setMetaTag(botName, directive);
  }

  /// Remove the robots meta tag (defaults to index,follow)
  static void remove() {
    if (!Webify.isInitialized) return;
    Webify.instance.platform.removeMetaTag('robots');
  }

  /// Common preset: allow everything
  static void allowAll() => set();

  /// Common preset: block everything
  static void blockAll() => set(index: false, follow: false);

  /// Common preset: noindex but follow links
  static void noIndexFollowLinks() => set(index: false, follow: true);

  static String _imagePreviewSize(int value) {
    if (value <= 0) return 'none';
    if (value <= 1) return 'standard';
    return 'large';
  }
}

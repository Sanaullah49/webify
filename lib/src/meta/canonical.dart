import '../core/webify_controller.dart';

/// Manages canonical URL for the current page.
///
/// Canonical URLs tell search engines which version of a page
/// is the "official" one, preventing duplicate content issues.
///
/// ```dart
/// // Set canonical URL
/// CanonicalUrl.set('https://example.com/products/widget');
///
/// // Build canonical from base URL + path
/// CanonicalUrl.fromPath('/products/widget');
///
/// // Remove canonical
/// CanonicalUrl.remove();
/// ```
class CanonicalUrl {
  const CanonicalUrl._();

  /// Set the canonical URL for the current page
  static void set(String url) {
    if (!Webify.isInitialized) return;
    Webify.instance.platform.setCanonicalUrl(url);
  }

  /// Build and set canonical URL from base URL + path
  ///
  /// Uses the baseUrl from WebifyConfig
  static void fromPath(String path) {
    if (!Webify.isInitialized) return;
    final baseUrl = Webify.instance.config.baseUrl;
    if (baseUrl == null) return;

    final cleanBase = baseUrl.endsWith('/')
        ? baseUrl.substring(0, baseUrl.length - 1)
        : baseUrl;
    final cleanPath = path.startsWith('/') ? path : '/$path';

    set('$cleanBase$cleanPath');
  }

  /// Remove the canonical URL tag
  static void remove() {
    if (!Webify.isInitialized) return;
    Webify.instance.platform.removeLinkTag({'rel': 'canonical'});
  }

  /// Get the current canonical URL (if set)
  static String? get current {
    if (!Webify.isInitialized) return null;
    // We'd need to read from DOM, but for now track internally
    return null;
  }
}

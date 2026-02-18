/// URL utilities for SEO operations.
class UrlUtils {
  const UrlUtils._();

  /// Normalize a URL by removing trailing slashes, fragments, etc.
  static String normalize(String url) {
    var normalized = url.trim();

    // Remove fragment
    final fragmentIndex = normalized.indexOf('#');
    if (fragmentIndex != -1) {
      normalized = normalized.substring(0, fragmentIndex);
    }

    // Remove trailing slash (except for root)
    if (normalized.length > 1 && normalized.endsWith('/')) {
      normalized = normalized.substring(0, normalized.length - 1);
    }

    return normalized;
  }

  /// Join a base URL with a path
  static String join(String baseUrl, String path) {
    final cleanBase = baseUrl.endsWith('/')
        ? baseUrl.substring(0, baseUrl.length - 1)
        : baseUrl;
    final cleanPath = path.startsWith('/') ? path : '/$path';

    return '$cleanBase$cleanPath';
  }

  /// Check if a URL is absolute (starts with http:// or https://)
  static bool isAbsolute(String url) {
    return url.startsWith('http://') || url.startsWith('https://');
  }

  /// Extract the path from a full URL
  static String extractPath(String url) {
    try {
      final uri = Uri.parse(url);
      return uri.path.isEmpty ? '/' : uri.path;
    } catch (_) {
      return url;
    }
  }

  /// Make a URL absolute using the base URL
  static String makeAbsolute(String url, String baseUrl) {
    if (isAbsolute(url)) return url;
    return join(baseUrl, url);
  }

  /// Create a slug from a string
  static String slugify(String input) {
    return input
        .toLowerCase()
        .trim()
        .replaceAll(RegExp(r'[^\w\s-]'), '')
        .replaceAll(RegExp(r'[\s_]+'), '-')
        .replaceAll(RegExp(r'-+'), '-')
        .replaceAll(RegExp(r'^-+|-+$'), '');
  }
}

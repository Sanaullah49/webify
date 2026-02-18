/// Sanitizes HTML content to prevent XSS attacks.
///
/// Used internally when injecting content into the DOM.
class HtmlSanitizer {
  const HtmlSanitizer._();

  /// Escape HTML special characters
  static String escape(String input) {
    return input
        .replaceAll('&', '&amp;')
        .replaceAll('<', '&lt;')
        .replaceAll('>', '&gt;')
        .replaceAll('"', '&quot;')
        .replaceAll("'", '&#x27;');
  }

  /// Escape for use inside an HTML attribute value
  static String escapeAttribute(String input) {
    return input
        .replaceAll('&', '&amp;')
        .replaceAll('"', '&quot;')
        .replaceAll("'", '&#x27;')
        .replaceAll('<', '&lt;')
        .replaceAll('>', '&gt;');
  }

  /// Strip all HTML tags from a string
  static String stripTags(String input) {
    return input.replaceAll(RegExp(r'<[^>]*>'), '');
  }

  /// Truncate text to a maximum length, adding ellipsis
  static String truncate(String input, int maxLength) {
    if (input.length <= maxLength) return input;
    return '${input.substring(0, maxLength - 3)}...';
  }

  /// Sanitize a meta description (strip tags, truncate to 160 chars)
  static String sanitizeDescription(String input) {
    final stripped = stripTags(input).trim();
    return truncate(stripped, 160);
  }

  /// Sanitize a meta title (strip tags, truncate to 60 chars)
  static String sanitizeTitle(String input) {
    final stripped = stripTags(input).trim();
    return truncate(stripped, 60);
  }
}

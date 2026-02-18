import 'sitemap_entry.dart';

/// Generates XML sitemap files for search engine crawlers.
///
/// ```dart
/// final sitemap = SitemapGenerator(
///   baseUrl: 'https://myapp.com',
///   entries: [
///     SitemapEntry(path: '/', priority: 1.0, changeFrequency: ChangeFrequency.daily),
///     SitemapEntry(path: '/about', priority: 0.8),
///     SitemapEntry(path: '/products', priority: 0.9),
///   ],
/// );
///
/// final xml = sitemap.generate();
/// // Write to web/sitemap.xml
/// ```
class SitemapGenerator {
  /// The base URL of your website (e.g., 'https://myapp.com')
  final String baseUrl;

  /// List of sitemap entries
  final List<SitemapEntry> entries;

  /// Optional XML stylesheet URL
  final String? xslStylesheet;

  SitemapGenerator({
    required this.baseUrl,
    required this.entries,
    this.xslStylesheet,
  });

  /// Generate the complete sitemap XML string
  String generate() {
    final buffer = StringBuffer();
    buffer.writeln('<?xml version="1.0" encoding="UTF-8"?>');

    if (xslStylesheet != null) {
      buffer.writeln(
        '<?xml-stylesheet type="text/xsl" href="$xslStylesheet"?>',
      );
    }

    buffer.writeln(
      '<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">',
    );

    final cleanBase = baseUrl.endsWith('/')
        ? baseUrl.substring(0, baseUrl.length - 1)
        : baseUrl;

    for (final entry in entries) {
      final cleanPath = entry.path.startsWith('/')
          ? entry.path
          : '/${entry.path}';
      final fullUrl = '$cleanBase$cleanPath';

      buffer.writeln('  <url>');
      buffer.writeln('    <loc>${_escapeXml(fullUrl)}</loc>');

      if (entry.lastModified != null) {
        buffer.writeln(
          '    <lastmod>${_formatDate(entry.lastModified!)}</lastmod>',
        );
      }

      buffer.writeln(
        '    <changefreq>${entry.changeFrequency.value}</changefreq>',
      );
      buffer.writeln(
        '    <priority>${entry.priority.toStringAsFixed(1)}</priority>',
      );

      buffer.writeln('  </url>');
    }

    buffer.writeln('</urlset>');
    return buffer.toString();
  }

  /// Generate a minified version (no extra whitespace)
  String generateMinified() {
    final buffer = StringBuffer();
    buffer.write('<?xml version="1.0" encoding="UTF-8"?>');
    buffer.write(
      '<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">',
    );

    final cleanBase = baseUrl.endsWith('/')
        ? baseUrl.substring(0, baseUrl.length - 1)
        : baseUrl;

    for (final entry in entries) {
      final cleanPath = entry.path.startsWith('/')
          ? entry.path
          : '/${entry.path}';
      final fullUrl = '$cleanBase$cleanPath';

      buffer.write('<url>');
      buffer.write('<loc>${_escapeXml(fullUrl)}</loc>');
      if (entry.lastModified != null) {
        buffer.write('<lastmod>${_formatDate(entry.lastModified!)}</lastmod>');
      }
      buffer.write('<changefreq>${entry.changeFrequency.value}</changefreq>');
      buffer.write('<priority>${entry.priority.toStringAsFixed(1)}</priority>');
      buffer.write('</url>');
    }

    buffer.write('</urlset>');
    return buffer.toString();
  }

  String _formatDate(DateTime date) {
    return '${date.year}-'
        '${date.month.toString().padLeft(2, '0')}-'
        '${date.day.toString().padLeft(2, '0')}';
  }

  String _escapeXml(String input) {
    return input
        .replaceAll('&', '&amp;')
        .replaceAll('<', '&lt;')
        .replaceAll('>', '&gt;')
        .replaceAll('"', '&quot;')
        .replaceAll("'", '&apos;');
  }
}

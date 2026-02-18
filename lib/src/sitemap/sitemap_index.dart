/// Generates a sitemap index file that references multiple sitemaps.
///
/// Use this when your site has more than 50,000 URLs or your
/// sitemap exceeds 50MB.
///
/// ```dart
/// final index = SitemapIndex(
///   baseUrl: 'https://myapp.com',
///   sitemaps: [
///     SitemapReference(path: '/sitemap-pages.xml'),
///     SitemapReference(path: '/sitemap-products.xml', lastModified: DateTime.now()),
///     SitemapReference(path: '/sitemap-blog.xml'),
///   ],
/// );
///
/// final xml = index.generate();
/// ```
class SitemapIndex {
  final String baseUrl;
  final List<SitemapReference> sitemaps;

  SitemapIndex({required this.baseUrl, required this.sitemaps});

  /// Generate the sitemap index XML
  String generate() {
    final buffer = StringBuffer();
    buffer.writeln('<?xml version="1.0" encoding="UTF-8"?>');
    buffer.writeln(
      '<sitemapindex xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">',
    );

    final cleanBase = baseUrl.endsWith('/')
        ? baseUrl.substring(0, baseUrl.length - 1)
        : baseUrl;

    for (final sitemap in sitemaps) {
      final cleanPath = sitemap.path.startsWith('/')
          ? sitemap.path
          : '/${sitemap.path}';

      buffer.writeln('  <sitemap>');
      buffer.writeln('    <loc>$cleanBase$cleanPath</loc>');

      if (sitemap.lastModified != null) {
        buffer.writeln(
          '    <lastmod>${_formatDate(sitemap.lastModified!)}</lastmod>',
        );
      }

      buffer.writeln('  </sitemap>');
    }

    buffer.writeln('</sitemapindex>');
    return buffer.toString();
  }

  String _formatDate(DateTime date) {
    return '${date.year}-'
        '${date.month.toString().padLeft(2, '0')}-'
        '${date.day.toString().padLeft(2, '0')}';
  }
}

/// A reference to a child sitemap in a sitemap index.
class SitemapReference {
  final String path;
  final DateTime? lastModified;

  const SitemapReference({required this.path, this.lastModified});
}

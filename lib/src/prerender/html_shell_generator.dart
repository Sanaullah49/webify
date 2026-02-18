/// Generates static HTML shell files for each route.
///
/// These HTML shells contain proper meta tags and structured data
/// that crawlers can read before Flutter loads. This is a build-time
/// tool, not a runtime tool.
///
/// ```dart
/// final generator = HtmlShellGenerator(
///   baseUrl: 'https://myapp.com',
///   templatePath: 'web/index.html',
/// );
///
/// generator.addPage(
///   path: '/',
///   title: 'Home | My App',
///   description: 'Welcome to My App',
///   ogImage: 'https://myapp.com/og-home.png',
/// );
///
/// generator.addPage(
///   path: '/about',
///   title: 'About | My App',
///   description: 'Learn about us',
/// );
///
/// final shells = generator.generate();
/// // shells is a Map<String, String> of path -> html content
/// ```
class HtmlShellGenerator {
  final String baseUrl;
  final String? baseTemplate;
  final List<HtmlShellPage> _pages = [];

  HtmlShellGenerator({required this.baseUrl, this.baseTemplate});

  /// Add a page to generate a shell for
  void addPage({
    required String path,
    required String title,
    String? description,
    String? ogImage,
    String? ogType,
    String? canonicalUrl,
    String? jsonLd,
    String? noscriptContent,
    Map<String, String>? additionalMeta,
  }) {
    _pages.add(
      HtmlShellPage(
        path: path,
        title: title,
        description: description,
        ogImage: ogImage,
        ogType: ogType,
        canonicalUrl: canonicalUrl,
        jsonLd: jsonLd,
        noscriptContent: noscriptContent,
        additionalMeta: additionalMeta,
      ),
    );
  }

  /// Generate HTML shells for all added pages
  ///
  /// Returns a map of path -> HTML content
  Map<String, String> generate() {
    final result = <String, String>{};

    final cleanBase = baseUrl.endsWith('/')
        ? baseUrl.substring(0, baseUrl.length - 1)
        : baseUrl;

    for (final page in _pages) {
      final html = _generateShell(page, cleanBase);
      result[page.path] = html;
    }

    return result;
  }

  String _generateShell(HtmlShellPage page, String cleanBase) {
    final cleanPath = page.path.startsWith('/') ? page.path : '/${page.path}';
    final fullUrl = page.canonicalUrl ?? '$cleanBase$cleanPath';

    final buffer = StringBuffer();
    buffer.writeln('<!DOCTYPE html>');
    buffer.writeln('<html lang="en">');
    buffer.writeln('<head>');
    buffer.writeln('  <meta charset="UTF-8">');
    buffer.writeln(
      '  <meta name="viewport" content="width=device-width, initial-scale=1.0">',
    );
    buffer.writeln('  <title>${_escape(page.title)}</title>');

    if (page.description != null) {
      buffer.writeln(
        '  <meta name="description" content="${_escape(page.description!)}">',
      );
    }

    buffer.writeln('  <link rel="canonical" href="${_escape(fullUrl)}">');

    // Open Graph
    buffer.writeln(
      '  <meta property="og:title" content="${_escape(page.title)}">',
    );
    if (page.description != null) {
      buffer.writeln(
        '  <meta property="og:description" content="${_escape(page.description!)}">',
      );
    }
    buffer.writeln('  <meta property="og:url" content="${_escape(fullUrl)}">');
    buffer.writeln(
      '  <meta property="og:type" content="${page.ogType ?? 'website'}">',
    );
    if (page.ogImage != null) {
      buffer.writeln(
        '  <meta property="og:image" content="${_escape(page.ogImage!)}">',
      );
    }

    // Twitter
    buffer.writeln(
      '  <meta name="twitter:card" content="summary_large_image">',
    );
    buffer.writeln(
      '  <meta name="twitter:title" content="${_escape(page.title)}">',
    );
    if (page.description != null) {
      buffer.writeln(
        '  <meta name="twitter:description" content="${_escape(page.description!)}">',
      );
    }

    // Additional meta
    page.additionalMeta?.forEach((name, content) {
      buffer.writeln(
        '  <meta name="${_escape(name)}" content="${_escape(content)}">',
      );
    });

    // JSON-LD
    if (page.jsonLd != null) {
      buffer.writeln(
        '  <script type="application/ld+json">${page.jsonLd}</script>',
      );
    }

    buffer.writeln('</head>');
    buffer.writeln('<body>');

    // Noscript fallback
    if (page.noscriptContent != null) {
      buffer.writeln('  <noscript>');
      buffer.writeln('    ${page.noscriptContent}');
      buffer.writeln('  </noscript>');
    }

    buffer.writeln('  <div id="flutter_target"></div>');
    buffer.writeln('</body>');
    buffer.writeln('</html>');

    return buffer.toString();
  }

  String _escape(String input) {
    return input
        .replaceAll('&', '&amp;')
        .replaceAll('<', '&lt;')
        .replaceAll('>', '&gt;')
        .replaceAll('"', '&quot;');
  }
}

/// Configuration for a single HTML shell page
class HtmlShellPage {
  final String path;
  final String title;
  final String? description;
  final String? ogImage;
  final String? ogType;
  final String? canonicalUrl;
  final String? jsonLd;
  final String? noscriptContent;
  final Map<String, String>? additionalMeta;

  const HtmlShellPage({
    required this.path,
    required this.title,
    this.description,
    this.ogImage,
    this.ogType,
    this.canonicalUrl,
    this.jsonLd,
    this.noscriptContent,
    this.additionalMeta,
  });
}

/// Generates robots.txt content for your website.
///
/// ```dart
/// final robots = RobotsTxt(
///   baseUrl: 'https://myapp.com',
///   rules: [
///     RobotsRule(
///       userAgent: '*',
///       allow: ['/'],
///       disallow: ['/admin', '/api', '/_internal'],
///     ),
///     RobotsRule(
///       userAgent: 'Googlebot',
///       allow: ['/'],
///       crawlDelay: 1,
///     ),
///   ],
///   sitemaps: ['/sitemap.xml'],
///   additionalLines: ['# Updated: 2025-06-01'],
/// );
///
/// final content = robots.generate();
/// ```
class RobotsTxt {
  final String baseUrl;
  final List<RobotsRule> rules;
  final List<String>? sitemaps;
  final List<String>? additionalLines;

  const RobotsTxt({
    required this.baseUrl,
    this.rules = const [],
    this.sitemaps,
    this.additionalLines,
  });

  /// Generate the robots.txt content string
  String generate() {
    final buffer = StringBuffer();

    final cleanBase = baseUrl.endsWith('/')
        ? baseUrl.substring(0, baseUrl.length - 1)
        : baseUrl;

    // Additional lines at top (comments, etc.)
    if (additionalLines != null) {
      for (final line in additionalLines!) {
        buffer.writeln(line);
      }
      buffer.writeln();
    }

    // Rules
    if (rules.isEmpty) {
      // Default: allow all
      buffer.writeln('User-agent: *');
      buffer.writeln('Allow: /');
    } else {
      for (var i = 0; i < rules.length; i++) {
        final rule = rules[i];
        buffer.writeln('User-agent: ${rule.userAgent}');

        for (final path in rule.allow) {
          buffer.writeln('Allow: $path');
        }

        for (final path in rule.disallow) {
          buffer.writeln('Disallow: $path');
        }

        if (rule.crawlDelay != null) {
          buffer.writeln('Crawl-delay: ${rule.crawlDelay}');
        }

        // Add blank line between rules
        if (i < rules.length - 1) {
          buffer.writeln();
        }
      }
    }

    // Sitemaps
    if (sitemaps != null && sitemaps!.isNotEmpty) {
      buffer.writeln();
      for (final sitemap in sitemaps!) {
        final sitemapUrl = sitemap.startsWith('http')
            ? sitemap
            : '$cleanBase${sitemap.startsWith('/') ? sitemap : '/$sitemap'}';
        buffer.writeln('Sitemap: $sitemapUrl');
      }
    }

    return buffer.toString();
  }

  /// Create a simple robots.txt that allows everything
  factory RobotsTxt.allowAll({
    required String baseUrl,
    String sitemapPath = '/sitemap.xml',
  }) {
    return RobotsTxt(
      baseUrl: baseUrl,
      rules: const [
        RobotsRule(userAgent: '*', allow: ['/']),
      ],
      sitemaps: [sitemapPath],
    );
  }

  /// Create a robots.txt that blocks everything
  factory RobotsTxt.blockAll({required String baseUrl}) {
    return RobotsTxt(
      baseUrl: baseUrl,
      rules: const [
        RobotsRule(userAgent: '*', disallow: ['/']),
      ],
    );
  }
}

/// A single rule block in robots.txt
class RobotsRule {
  final String userAgent;
  final List<String> allow;
  final List<String> disallow;
  final int? crawlDelay;

  const RobotsRule({
    this.userAgent = '*',
    this.allow = const [],
    this.disallow = const [],
    this.crawlDelay,
  });
}

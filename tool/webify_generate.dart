/// CLI tool to generate sitemap.xml and robots.txt
///
/// Usage:
///   dart run tool/webify_generate.dart
///
/// Or add to your build process:
///   dart run webify:generate

import 'dart:io';

void main(List<String> args) {
  print('🌐 Webify Sitemap & Robots Generator');
  print('────────────────────────────────────');

  final configFile = File('webify.yaml');
  if (!configFile.existsSync()) {
    print('');
    print('No webify.yaml found. Creating a template...');
    _createTemplate();
    print('');
    print('✅ Created webify.yaml — edit it with your routes, then run again.');
    return;
  }

  // Parse the config file (simple YAML-like parsing)
  final config = _parseConfig(configFile.readAsStringSync());

  final baseUrl = config['base_url'];
  if (baseUrl == null || baseUrl.isEmpty) {
    print('❌ Error: base_url is required in webify.yaml');
    exit(1);
  }

  // Generate sitemap
  final sitemapBuffer = StringBuffer();
  sitemapBuffer.writeln('<?xml version="1.0" encoding="UTF-8"?>');
  sitemapBuffer.writeln(
    '<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">',
  );

  final routes = config['routes'] as List<Map<String, String>>? ?? [];

  if (routes.isEmpty) {
    print('⚠️  No routes found in webify.yaml');
  }

  final cleanBase = baseUrl.endsWith('/')
      ? baseUrl.substring(0, baseUrl.length - 1)
      : baseUrl;

  for (final route in routes) {
    final path = route['path'] ?? '/';
    final priority = route['priority'] ?? '0.5';
    final changefreq = route['changefreq'] ?? 'weekly';

    final cleanPath = path.startsWith('/') ? path : '/$path';
    final fullUrl = '$cleanBase$cleanPath';

    sitemapBuffer.writeln('  <url>');
    sitemapBuffer.writeln('    <loc>$fullUrl</loc>');
    sitemapBuffer.writeln('    <changefreq>$changefreq</changefreq>');
    sitemapBuffer.writeln('    <priority>$priority</priority>');
    sitemapBuffer.writeln('  </url>');
  }

  sitemapBuffer.writeln('</urlset>');

  // Write sitemap.xml
  final outputDir = config['output_dir'] ?? 'web';
  final sitemapFile = File('$outputDir/sitemap.xml');
  sitemapFile.createSync(recursive: true);
  sitemapFile.writeAsStringSync(sitemapBuffer.toString());
  print('✅ Generated $outputDir/sitemap.xml (${routes.length} URLs)');

  // Generate robots.txt
  final robotsBuffer = StringBuffer();

  final disallow = (config['disallow'] as List<String>?) ?? [];
  final allow = (config['allow'] as List<String>?) ?? ['/'];

  robotsBuffer.writeln('User-agent: *');

  for (final path in allow) {
    robotsBuffer.writeln('Allow: $path');
  }
  for (final path in disallow) {
    robotsBuffer.writeln('Disallow: $path');
  }

  robotsBuffer.writeln('');
  robotsBuffer.writeln('Sitemap: $cleanBase/sitemap.xml');

  final robotsFile = File('$outputDir/robots.txt');
  robotsFile.createSync(recursive: true);
  robotsFile.writeAsStringSync(robotsBuffer.toString());
  print('✅ Generated $outputDir/robots.txt');

  print('');
  print('Done! Deploy these files with your Flutter Web build.');
}

void _createTemplate() {
  final template = '''
# Webify Configuration
# Run: dart run tool/webify_generate.dart

base_url: https://myapp.com
output_dir: web

# Routes for sitemap.xml
routes:
  - path: /
    priority: 1.0
    changefreq: daily

  - path: /about
    priority: 0.8
    changefreq: monthly

  - path: /products
    priority: 0.9
    changefreq: weekly

  - path: /blog
    priority: 0.7
    changefreq: daily

  - path: /contact
    priority: 0.5
    changefreq: yearly

# Paths to disallow in robots.txt
disallow:
  - /admin
  - /api
  - /_internal

# Paths to explicitly allow
allow:
  - /
''';

  File('webify.yaml').writeAsStringSync(template);
}

Map<String, dynamic> _parseConfig(String content) {
  final config = <String, dynamic>{};
  final routes = <Map<String, String>>[];
  final disallow = <String>[];
  final allow = <String>[];

  String? currentSection;
  Map<String, String>? currentRoute;

  for (var line in content.split('\n')) {
    line = line.trimRight();

    // Skip comments and empty lines
    if (line.trim().isEmpty || line.trim().startsWith('#')) continue;

    // Top-level key
    if (!line.startsWith(' ') && !line.startsWith('\t') && line.contains(':')) {
      // Save previous route
      if (currentRoute != null && currentRoute.isNotEmpty) {
        routes.add(currentRoute);
        currentRoute = null;
      }

      final colonIndex = line.indexOf(':');
      final key = line.substring(0, colonIndex).trim();
      final value = line.substring(colonIndex + 1).trim();

      if (key == 'routes' || key == 'disallow' || key == 'allow') {
        currentSection = key;
      } else {
        config[key] = value;
        currentSection = null;
      }
      continue;
    }

    // List/nested items
    final trimmed = line.trim();
    if (currentSection == 'routes') {
      if (trimmed.startsWith('- path:')) {
        // Save previous route
        if (currentRoute != null && currentRoute.isNotEmpty) {
          routes.add(currentRoute);
        }
        currentRoute = {'path': trimmed.substring('- path:'.length).trim()};
      } else if (currentRoute != null && trimmed.contains(':')) {
        final colonIndex = trimmed.indexOf(':');
        final key = trimmed.substring(0, colonIndex).trim();
        final value = trimmed.substring(colonIndex + 1).trim();
        currentRoute[key] = value;
      }
    } else if (currentSection == 'disallow') {
      if (trimmed.startsWith('- ')) {
        disallow.add(trimmed.substring(2).trim());
      }
    } else if (currentSection == 'allow') {
      if (trimmed.startsWith('- ')) {
        allow.add(trimmed.substring(2).trim());
      }
    }
  }

  // Save last route
  if (currentRoute != null && currentRoute.isNotEmpty) {
    routes.add(currentRoute);
  }

  config['routes'] = routes;
  config['disallow'] = disallow;
  config['allow'] = allow;

  return config;
}

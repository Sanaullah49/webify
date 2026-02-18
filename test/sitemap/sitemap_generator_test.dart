import 'package:flutter_test/flutter_test.dart';
import 'package:webify_toolkit/webify.dart';

void main() {
  group('SitemapGenerator', () {
    test('generates valid XML', () {
      final sitemap = SitemapGenerator(
        baseUrl: 'https://example.com',
        entries: [
          const SitemapEntry(
            path: '/',
            priority: 1.0,
            changeFrequency: ChangeFrequency.daily,
          ),
          SitemapEntry(
            path: '/about',
            priority: 0.8,
            lastModified: DateTime(2025, 6, 1),
          ),
        ],
      );

      final xml = sitemap.generate();

      expect(xml, contains('<?xml version="1.0" encoding="UTF-8"?>'));
      expect(xml, contains('<urlset xmlns='));
      expect(xml, contains('<loc>https://example.com/</loc>'));
      expect(xml, contains('<loc>https://example.com/about</loc>'));
      expect(xml, contains('<priority>1.0</priority>'));
      expect(xml, contains('<priority>0.8</priority>'));
      expect(xml, contains('<changefreq>daily</changefreq>'));
      expect(xml, contains('<lastmod>2025-06-01</lastmod>'));
    });

    test('handles trailing slash in baseUrl', () {
      final sitemap = SitemapGenerator(
        baseUrl: 'https://example.com/',
        entries: [const SitemapEntry(path: '/about')],
      );

      final xml = sitemap.generate();
      expect(xml, contains('<loc>https://example.com/about</loc>'));
      expect(xml, isNot(contains('example.com//about')));
    });

    test('handles path without leading slash', () {
      final sitemap = SitemapGenerator(
        baseUrl: 'https://example.com',
        entries: [const SitemapEntry(path: 'products')],
      );

      final xml = sitemap.generate();
      expect(xml, contains('<loc>https://example.com/products</loc>'));
    });

    test('escapes XML special characters', () {
      final sitemap = SitemapGenerator(
        baseUrl: 'https://example.com',
        entries: [const SitemapEntry(path: '/search?q=a&b=c')],
      );

      final xml = sitemap.generate();
      expect(xml, contains('&amp;'));
    });

    test('generateMinified produces compact output', () {
      final sitemap = SitemapGenerator(
        baseUrl: 'https://example.com',
        entries: [const SitemapEntry(path: '/')],
      );

      final minified = sitemap.generateMinified();
      expect(minified, isNot(contains('\n')));
    });
  });

  group('SitemapIndex', () {
    test('generates valid index XML', () {
      final index = SitemapIndex(
        baseUrl: 'https://example.com',
        sitemaps: [
          const SitemapReference(path: '/sitemap-pages.xml'),
          SitemapReference(
            path: '/sitemap-products.xml',
            lastModified: DateTime(2025, 6, 1),
          ),
        ],
      );

      final xml = index.generate();

      expect(xml, contains('<sitemapindex'));
      expect(xml, contains('sitemap-pages.xml'));
      expect(xml, contains('<lastmod>2025-06-01</lastmod>'));
    });
  });

  group('RobotsTxt', () {
    test('generates valid robots.txt', () {
      const robots = RobotsTxt(
        baseUrl: 'https://example.com',
        rules: [
          RobotsRule(
            userAgent: '*',
            allow: ['/'],
            disallow: ['/admin', '/api'],
          ),
        ],
        sitemaps: ['/sitemap.xml'],
      );

      final content = robots.generate();

      expect(content, contains('User-agent: *'));
      expect(content, contains('Allow: /'));
      expect(content, contains('Disallow: /admin'));
      expect(content, contains('Disallow: /api'));
      expect(content, contains('Sitemap: https://example.com/sitemap.xml'));
    });

    test('allowAll factory', () {
      final robots = RobotsTxt.allowAll(baseUrl: 'https://example.com');
      final content = robots.generate();

      expect(content, contains('Allow: /'));
      expect(content, contains('Sitemap:'));
    });

    test('blockAll factory', () {
      final robots = RobotsTxt.blockAll(baseUrl: 'https://example.com');
      final content = robots.generate();

      expect(content, contains('Disallow: /'));
    });

    test('includes crawl delay', () {
      const robots = RobotsTxt(
        baseUrl: 'https://example.com',
        rules: [RobotsRule(userAgent: 'Googlebot', crawlDelay: 2)],
      );

      final content = robots.generate();
      expect(content, contains('User-agent: Googlebot'));
      expect(content, contains('Crawl-delay: 2'));
    });
  });
}

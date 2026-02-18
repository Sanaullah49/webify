/// CLI tool to audit SEO configuration
///
/// Usage:
///   dart run tool/webify_audit.dart

import 'dart:io';

void main(List<String> args) {
  print('🔍 Webify SEO Audit');
  print('───────────────────');
  print('');

  var issues = 0;
  var warnings = 0;
  var passed = 0;

  // Check web/index.html
  final indexFile = File('web/index.html');
  if (indexFile.existsSync()) {
    final content = indexFile.readAsStringSync();

    // Check for meta viewport
    if (content.contains('meta name="viewport"')) {
      _pass('Viewport meta tag found');
      passed++;
    } else {
      _error('Missing viewport meta tag in web/index.html');
      issues++;
    }

    // Check for base href
    if (content.contains('<base href')) {
      _pass('Base href found');
      passed++;
    } else {
      _warn('Missing <base href> in web/index.html');
      warnings++;
    }

    // Check for title
    if (content.contains('<title>')) {
      _pass('Default <title> found');
      passed++;
    } else {
      _error('Missing <title> in web/index.html');
      issues++;
    }

    // Check for description
    if (content.contains('meta name="description"')) {
      _pass('Default meta description found');
      passed++;
    } else {
      _warn('Missing default meta description in web/index.html');
      warnings++;
    }

    // Check for og tags
    if (content.contains('og:title')) {
      _pass('Open Graph tags found');
      passed++;
    } else {
      _warn(
        'No Open Graph tags in web/index.html (will be set by webify_toolkit)',
      );
      warnings++;
    }

    // Check for flutter.js loading
    if (content.contains('flutter.js') ||
        content.contains('flutter_bootstrap.js')) {
      _pass('Flutter loader script found');
      passed++;
    } else {
      _warn('Flutter loader script not found');
      warnings++;
    }

    // Check renderer configuration
    if (content.contains('canvaskit') ||
        content.contains('html') ||
        content.contains('auto')) {
      _info('Renderer configuration detected');
    } else {
      _info('No explicit renderer config — Flutter will use auto');
    }
  } else {
    _error('web/index.html not found — are you in a Flutter project?');
    issues++;
  }

  print('');

  // Check for sitemap.xml
  final sitemapFile = File('web/sitemap.xml');
  if (sitemapFile.existsSync()) {
    final content = sitemapFile.readAsStringSync();
    final urlCount = '<url>'.allMatches(content).length;
    _pass('sitemap.xml found ($urlCount URLs)');
    passed++;

    if (urlCount == 0) {
      _warn('sitemap.xml has no URLs');
      warnings++;
    }
  } else {
    _warn('No web/sitemap.xml — run: dart run tool/webify_generate.dart');
    warnings++;
  }

  // Check for robots.txt
  final robotsFile = File('web/robots.txt');
  if (robotsFile.existsSync()) {
    final content = robotsFile.readAsStringSync();
    _pass('robots.txt found');
    passed++;

    if (!content.contains('Sitemap:')) {
      _warn('robots.txt doesn\'t reference a sitemap');
      warnings++;
    }
  } else {
    _warn('No web/robots.txt — run: dart run tool/webify_generate.dart');
    warnings++;
  }

  // Check pubspec.yaml for webify_toolkit (or legacy webify)
  final pubspec = File('pubspec.yaml');
  if (pubspec.existsSync()) {
    final content = pubspec.readAsStringSync();
    if (content.contains('webify_toolkit:')) {
      _pass('webify_toolkit is in dependencies');
      passed++;
    } else if (content.contains('webify:')) {
      _pass('webify is in dependencies (legacy package name)');
      passed++;
    } else {
      _info('webify_toolkit not found in pubspec.yaml dependencies');
    }
  }

  print('');

  // Check for webify.yaml config
  final webifyConfig = File('webify.yaml');
  if (webifyConfig.existsSync()) {
    _pass('webify.yaml configuration found');
    passed++;
  } else {
    _info('No webify.yaml — run: dart run tool/webify_generate.dart to create');
  }

  // Summary
  print('');
  print('═══════════════════');
  print('SEO Audit Summary');
  print('═══════════════════');
  print('  ✅ Passed:   $passed');
  print('  ⚠️  Warnings: $warnings');
  print('  ❌ Errors:   $issues');
  print('');

  if (issues > 0) {
    print('Fix the errors above for basic SEO functionality.');
    exit(1);
  } else if (warnings > 0) {
    print('Good foundation! Address warnings for optimal SEO.');
  } else {
    print('🎉 Excellent! Your Flutter Web app is SEO-ready!');
  }
}

void _pass(String message) => print('  ✅ $message');
void _error(String message) => print('  ❌ $message');
void _warn(String message) => print('  ⚠️  $message');
void _info(String message) => print('  ℹ️  $message');

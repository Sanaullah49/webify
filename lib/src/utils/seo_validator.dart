import 'package:flutter/foundation.dart';

import '../core/platform/platform_interface.dart';
import '../core/webify_controller.dart';

/// Development-time SEO audit tool.
///
/// Checks the current page for common SEO issues and prints
/// warnings to the console.
///
/// ```dart
/// // Run audit on current page
/// SeoValidator.audit();
///
/// // Run audit with specific checks
/// SeoValidator.auditPage(
///   title: 'My Page',
///   description: 'My description',
///   canonicalUrl: 'https://example.com/page',
/// );
/// ```
class SeoValidator {
  const SeoValidator._();

  /// Audit the current page and print issues to console
  static List<SeoAuditResult> audit() {
    if (!Webify.isInitialized) {
      return [
        const SeoAuditResult(
          severity: AuditSeverity.error,
          rule: 'initialization',
          message: 'Webify is not initialized. Call Webify.initialize() first.',
        ),
      ];
    }

    final results = <SeoAuditResult>[];
    final webify = Webify.instance;
    final meta = webify.currentMeta;

    // Check title
    if (webify.currentTitle == null || webify.currentTitle!.isEmpty) {
      results.add(
        const SeoAuditResult(
          severity: AuditSeverity.error,
          rule: 'title-missing',
          message: 'Page title is missing. Every page must have a <title>.',
          fix: 'Add title parameter to SeoHead or SeoPage widget.',
        ),
      );
    } else if (webify.currentTitle!.length > 60) {
      results.add(
        SeoAuditResult(
          severity: AuditSeverity.warning,
          rule: 'title-too-long',
          message:
              'Title is ${webify.currentTitle!.length} chars (recommended: ≤60).',
          fix: 'Shorten your title for better display in search results.',
        ),
      );
    }

    // Check description
    final description = meta['description'];
    if (description == null || description.isEmpty) {
      results.add(
        const SeoAuditResult(
          severity: AuditSeverity.error,
          rule: 'description-missing',
          message: 'Meta description is missing.',
          fix: 'Add description parameter to SeoHead or SeoPage widget.',
        ),
      );
    } else if (description.length > 160) {
      results.add(
        SeoAuditResult(
          severity: AuditSeverity.warning,
          rule: 'description-too-long',
          message:
              'Description is ${description.length} chars (recommended: ≤160).',
          fix: 'Shorten your description. Google truncates after ~160 chars.',
        ),
      );
    } else if (description.length < 50) {
      results.add(
        const SeoAuditResult(
          severity: AuditSeverity.info,
          rule: 'description-too-short',
          message: 'Description is very short (recommended: 50-160 chars).',
          fix:
              'Write a more detailed description for better click-through rates.',
        ),
      );
    }

    // Check OG tags
    if (!meta.containsKey('og:title')) {
      results.add(
        const SeoAuditResult(
          severity: AuditSeverity.warning,
          rule: 'og-title-missing',
          message: 'og:title is missing. Social shares won\'t show a title.',
          fix: 'SeoHead automatically sets og:title from the title parameter.',
        ),
      );
    }

    if (!meta.containsKey('og:image')) {
      results.add(
        const SeoAuditResult(
          severity: AuditSeverity.warning,
          rule: 'og-image-missing',
          message:
              'og:image is missing. Social shares won\'t show a preview image.',
          fix: 'Add ogImage parameter or ogTags with image to SeoHead.',
        ),
      );
    }

    // Check Twitter card
    if (!meta.containsKey('twitter:card')) {
      results.add(
        const SeoAuditResult(
          severity: AuditSeverity.info,
          rule: 'twitter-card-missing',
          message: 'Twitter card meta is missing.',
          fix: 'Add twitterCard parameter to SeoHead for Twitter/X previews.',
        ),
      );
    }

    // Check canonical
    // Note: We can't easily read canonical from our tracking,
    // but we can check if it was set through meta
    if (!meta.containsKey('og:url')) {
      results.add(
        const SeoAuditResult(
          severity: AuditSeverity.info,
          rule: 'canonical-missing',
          message: 'Canonical URL may not be set.',
          fix: 'Add canonicalUrl parameter to SeoHead or SeoPage.',
        ),
      );
    }

    // Renderer warning
    if (webify.platform.isWeb) {
      final renderer = webify.platform.rendererType;
      if (renderer == RendererType.canvasKit) {
        results.add(
          const SeoAuditResult(
            severity: AuditSeverity.info,
            rule: 'canvaskit-renderer',
            message:
                'CanvasKit renderer detected. All visual content is invisible '
                'to crawlers. Meta tags and JSON-LD from webify are your '
                'only SEO signals.',
          ),
        );
      }
    }

    // Print results in debug mode
    if (Webify.instance.config.debugMode) {
      _printResults(results);
    }

    return results;
  }

  /// Audit specific values without reading from DOM
  static List<SeoAuditResult> auditPage({
    String? title,
    String? description,
    String? canonicalUrl,
    String? ogImage,
    List<String>? keywords,
  }) {
    final results = <SeoAuditResult>[];

    if (title == null || title.isEmpty) {
      results.add(
        const SeoAuditResult(
          severity: AuditSeverity.error,
          rule: 'title-missing',
          message: 'Page title is empty.',
        ),
      );
    } else if (title.length > 60) {
      results.add(
        SeoAuditResult(
          severity: AuditSeverity.warning,
          rule: 'title-too-long',
          message: 'Title is ${title.length} chars (recommended: ≤60).',
        ),
      );
    }

    if (description == null || description.isEmpty) {
      results.add(
        const SeoAuditResult(
          severity: AuditSeverity.error,
          rule: 'description-missing',
          message: 'Meta description is empty.',
        ),
      );
    } else if (description.length > 160) {
      results.add(
        SeoAuditResult(
          severity: AuditSeverity.warning,
          rule: 'description-too-long',
          message:
              'Description is ${description.length} chars (recommended: ≤160).',
        ),
      );
    }

    if (canonicalUrl == null || canonicalUrl.isEmpty) {
      results.add(
        const SeoAuditResult(
          severity: AuditSeverity.warning,
          rule: 'canonical-missing',
          message: 'Canonical URL is not set.',
        ),
      );
    }

    if (ogImage == null || ogImage.isEmpty) {
      results.add(
        const SeoAuditResult(
          severity: AuditSeverity.warning,
          rule: 'og-image-missing',
          message: 'OG image is not set.',
        ),
      );
    }

    return results;
  }

  static void _printResults(List<SeoAuditResult> results) {
    if (results.isEmpty) {
      debugPrint('[webify] ✅ SEO audit passed — no issues found');
      return;
    }

    debugPrint('[webify] SEO Audit Results:');
    for (final result in results) {
      final icon = switch (result.severity) {
        AuditSeverity.error => '❌',
        AuditSeverity.warning => '⚠️',
        AuditSeverity.info => 'ℹ️',
      };
      debugPrint('[webify]   $icon [${result.rule}] ${result.message}');
      if (result.fix != null) {
        debugPrint('[webify]     💡 Fix: ${result.fix}');
      }
    }
  }
}

/// Result of an SEO audit check
class SeoAuditResult {
  final AuditSeverity severity;
  final String rule;
  final String message;
  final String? fix;

  const SeoAuditResult({
    required this.severity,
    required this.rule,
    required this.message,
    this.fix,
  });

  @override
  String toString() => '${severity.name}: [$rule] $message';
}

/// Severity level of an audit result
enum AuditSeverity { error, warning, info }

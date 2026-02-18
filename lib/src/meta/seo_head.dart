import 'package:flutter/widgets.dart';

import '../core/webify_controller.dart';
import '../structured_data/json_ld.dart';
import 'og_tags.dart';
import 'twitter_card.dart';

/// Declarative SEO meta tags management widget.
///
/// Place this in your widget tree (typically at the page level)
/// to set all meta tags for the current page. When this widget
/// is removed or updated, meta tags update automatically.
///
/// **Basic usage:**
/// ```dart
/// SeoHead(
///   title: 'My Page Title',
///   description: 'Page description for search engines',
///   child: MyPageContent(),
/// )
/// ```
///
/// **Full usage:**
/// ```dart
/// SeoHead(
///   title: 'Product Name',
///   description: 'Amazing product that solves your problems',
///   canonicalUrl: 'https://example.com/products/my-product',
///   keywords: ['flutter', 'seo', 'web'],
///   ogTags: OgTags(
///     image: 'https://example.com/og-image.png',
///     type: OgType.product,
///   ),
///   twitterCard: TwitterCardConfig(
///     card: TwitterCardType.summaryLargeImage,
///     creator: '@myhandle',
///   ),
///   structuredData: [
///     ProductSchema(name: 'Product Name', ...),
///   ],
///   child: ProductPageContent(),
/// )
/// ```
class SeoHead extends StatefulWidget {
  // ── Core Meta ──────────────────────────────

  /// Page title — used for title and og:title fallback
  final String? title;

  /// Meta description — used for description and og:description fallback
  final String? description;

  /// Meta keywords
  final List<String>? keywords;

  /// Canonical URL for this page
  final String? canonicalUrl;

  /// Author name
  final String? author;

  // ── Open Graph ─────────────────────────────

  /// Open Graph tags — if null, falls back to title/description/image
  final OgTags? ogTags;

  /// Shorthand for og:image (used when ogTags is null)
  final String? ogImage;

  /// Shorthand for og:type (used when ogTags is null)
  final OgType? ogType;

  // ── Twitter Card ───────────────────────────

  /// Twitter card configuration
  final TwitterCardConfig? twitterCard;

  // ── Robots ─────────────────────────────────

  /// Whether search engines should index this page
  final bool? indexable;

  /// Whether search engines should follow links on this page
  final bool? followable;

  /// Raw robots directive (overrides indexable/followable)
  final String? robots;

  // ── Structured Data ────────────────────────

  /// JSON-LD structured data schemas to inject
  final List<JsonLdSchema>? structuredData;

  // ── Noscript Fallback ──────────────────────

  /// Title for noscript fallback (defaults to [title])
  final String? noscriptTitle;

  /// Description for noscript fallback (defaults to [description])
  final String? noscriptDescription;

  /// Custom HTML body for noscript fallback
  final String? noscriptBody;

  /// Navigation links for noscript fallback
  final List<NoscriptLink>? noscriptLinks;

  // ── Custom ─────────────────────────────────

  /// Custom name-based meta tags
  final Map<String, String>? customMeta;

  /// Custom property-based meta tags
  final Map<String, String>? customPropertyMeta;

  /// Custom link tags
  final List<Map<String, String>>? customLinkTags;

  // ── Behavior ───────────────────────────────

  /// Whether to automatically track a page view
  final bool trackPageView;

  /// Additional analytics parameters for page view tracking
  final Map<String, dynamic>? trackingParameters;

  /// Child widget — SeoHead can wrap content or be standalone
  final Widget? child;

  const SeoHead({
    super.key,
    this.title,
    this.description,
    this.keywords,
    this.canonicalUrl,
    this.author,
    this.ogTags,
    this.ogImage,
    this.ogType,
    this.twitterCard,
    this.indexable,
    this.followable,
    this.robots,
    this.structuredData,
    this.noscriptTitle,
    this.noscriptDescription,
    this.noscriptBody,
    this.noscriptLinks,
    this.customMeta,
    this.customPropertyMeta,
    this.customLinkTags,
    this.trackPageView = true,
    this.trackingParameters,
    this.child,
  });

  @override
  State<SeoHead> createState() => _SeoHeadState();
}

class _SeoHeadState extends State<SeoHead> {
  @override
  void initState() {
    super.initState();
    _applyMeta();
  }

  @override
  void didUpdateWidget(SeoHead oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_hasChanged(oldWidget)) {
      _applyMeta();
    }
  }

  bool _hasChanged(SeoHead old) {
    return old.title != widget.title ||
        old.description != widget.description ||
        old.canonicalUrl != widget.canonicalUrl ||
        old.ogImage != widget.ogImage ||
        old.ogTags != widget.ogTags ||
        old.twitterCard != widget.twitterCard ||
        old.indexable != widget.indexable ||
        old.followable != widget.followable ||
        old.robots != widget.robots ||
        old.author != widget.author ||
        old.structuredData != widget.structuredData;
  }

  void _applyMeta() {
    if (!Webify.isInitialized) return;

    final webify = Webify.instance;

    // Build robots directive
    String? robotsDirective = widget.robots;
    if (robotsDirective == null &&
        (widget.indexable != null || widget.followable != null)) {
      final index = widget.indexable ?? true;
      final follow = widget.followable ?? true;
      robotsDirective =
          '${index ? 'index' : 'noindex'}, ${follow ? 'follow' : 'nofollow'}';
    }

    // Resolve OG tags
    final ogImage = widget.ogTags?.image ?? widget.ogImage;
    final ogType = widget.ogTags?.type ?? widget.ogType;

    // Build custom property meta from OgTags
    final propertyMeta = <String, String>{};
    if (widget.ogTags != null) {
      propertyMeta.addAll(widget.ogTags!.toMap());
    }
    if (widget.customPropertyMeta != null) {
      propertyMeta.addAll(widget.customPropertyMeta!);
    }

    // Build custom name meta from TwitterCardConfig
    final nameMeta = <String, String>{};
    if (widget.twitterCard != null) {
      nameMeta.addAll(widget.twitterCard!.toMap());
    }
    if (widget.customMeta != null) {
      nameMeta.addAll(widget.customMeta!);
    }

    webify.updateMeta(
      title: widget.title,
      description: widget.description,
      keywords: widget.keywords?.join(', '),
      canonicalUrl: widget.canonicalUrl,
      author: widget.author,
      // OG
      ogTitle: widget.ogTags?.title,
      ogDescription: widget.ogTags?.description,
      ogImage: widget.ogTags == null ? ogImage : null,
      ogType: ogType?.value,
      ogUrl: widget.ogTags?.url,
      ogSiteName: widget.ogTags?.siteName,
      // Twitter
      twitterCard: widget.twitterCard?.card.value,
      twitterTitle: widget.twitterCard?.title,
      twitterDescription: widget.twitterCard?.description,
      twitterImage: widget.twitterCard?.image,
      twitterSite: widget.twitterCard?.site,
      twitterCreator: widget.twitterCard?.creator,
      // Robots
      robots: robotsDirective,
      // Custom (includes resolved OG and Twitter from objects)
      customMeta: nameMeta.isNotEmpty ? nameMeta : null,
      customPropertyMeta: propertyMeta.isNotEmpty ? propertyMeta : null,
    );

    // Inject structured data
    if (widget.structuredData != null) {
      for (final schema in widget.structuredData!) {
        webify.injectJsonLd(schema.toJsonLdMinified());
      }
    }

    // Custom link tags
    if (widget.customLinkTags != null) {
      for (final linkAttrs in widget.customLinkTags!) {
        webify.platform.setLinkTag(linkAttrs);
      }
    }

    // Noscript fallback
    if (webify.config.enableNoscriptFallback &&
        (widget.noscriptTitle != null || widget.title != null)) {
      webify.injectNoscriptFallback(
        title: widget.noscriptTitle ?? widget.title ?? '',
        description: widget.noscriptDescription ?? widget.description,
        bodyHtml: widget.noscriptBody,
        links: widget.noscriptLinks,
      );
    }

    // Track page view
    if (widget.trackPageView) {
      webify.trackPageView(
        path: widget.canonicalUrl ?? webify.platform.currentPath,
        title: widget.title,
        parameters: widget.trackingParameters,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return widget.child ?? const SizedBox.shrink();
  }
}

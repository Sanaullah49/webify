import 'package:flutter/widgets.dart';

import '../core/webify_controller.dart';
import '../meta/og_tags.dart';
import '../meta/seo_head.dart';
import '../meta/twitter_card.dart';
import '../structured_data/json_ld.dart';

/// All-in-one SEO page wrapper widget.
///
/// Wraps a page with complete SEO metadata. This is the simplest
/// way to add SEO to any page in your Flutter Web app.
///
/// ```dart
/// SeoPage(
///   title: 'About Us',
///   description: 'Learn about our company and mission',
///   ogImage: 'https://example.com/about-og.png',
///   canonicalUrl: 'https://example.com/about',
///   structuredData: [
///     BreadcrumbSchema(items: [
///       BreadcrumbItem(name: 'Home', url: 'https://example.com'),
///       BreadcrumbItem(name: 'About'),
///     ]),
///   ],
///   child: AboutPageContent(),
/// )
/// ```
class SeoPage extends StatelessWidget {
  /// Page title (required) — sets <title>, og:title, twitter:title
  final String title;

  /// The page content widget
  final Widget child;

  /// Meta description — sets description, og:description, twitter:description
  final String? description;

  /// OG image URL — sets og:image and twitter:image
  final String? ogImage;

  /// Canonical URL for this page
  final String? canonicalUrl;

  /// SEO keywords
  final List<String>? keywords;

  /// Author name
  final String? author;

  /// JSON-LD structured data to inject
  final List<JsonLdSchema>? structuredData;

  /// Whether search engines should index this page
  final bool indexable;

  /// Whether search engines should follow links on this page
  final bool followable;

  /// Open Graph configuration (overrides defaults from title/description/ogImage)
  final OgTags? ogTags;

  /// Twitter card configuration
  final TwitterCardConfig? twitterCard;

  /// Custom name-based meta tags
  final Map<String, String>? customMeta;

  /// Custom property-based meta tags
  final Map<String, String>? customPropertyMeta;

  /// Whether to track page view automatically
  final bool trackPageView;

  /// Links for noscript navigation fallback
  final List<NoscriptLink>? noscriptLinks;

  /// Additional noscript HTML content
  final String? noscriptBody;

  const SeoPage({
    super.key,
    required this.title,
    required this.child,
    this.description,
    this.ogImage,
    this.canonicalUrl,
    this.keywords,
    this.author,
    this.structuredData,
    this.indexable = true,
    this.followable = true,
    this.ogTags,
    this.twitterCard,
    this.customMeta,
    this.customPropertyMeta,
    this.trackPageView = true,
    this.noscriptLinks,
    this.noscriptBody,
  });

  @override
  Widget build(BuildContext context) {
    return SeoHead(
      title: title,
      description: description,
      keywords: keywords,
      canonicalUrl: canonicalUrl,
      author: author,
      ogTags: ogTags,
      ogImage: ogImage,
      twitterCard: twitterCard,
      indexable: indexable,
      followable: followable,
      structuredData: structuredData,
      noscriptTitle: title,
      noscriptDescription: description,
      noscriptLinks: noscriptLinks,
      noscriptBody: noscriptBody,
      customMeta: customMeta,
      customPropertyMeta: customPropertyMeta,
      trackPageView: trackPageView,
      child: child,
    );
  }
}

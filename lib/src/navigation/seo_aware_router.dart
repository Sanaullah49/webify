import 'package:flutter/widgets.dart';

import '../core/webify_controller.dart';
import '../structured_data/json_ld.dart';

/// Mixin for StatefulWidget pages that need SEO metadata.
///
/// Provides a declarative way to define SEO properties for a page
/// without using the [SeoHead] widget.
///
/// ```dart
/// class ProductPage extends StatefulWidget {
///   final String productId;
///   const ProductPage({required this.productId});
///
///   @override
///   State<ProductPage> createState() => _ProductPageState();
/// }
///
/// class _ProductPageState extends State<ProductPage> with SeoAwarePage {
///   @override
///   String get seoTitle => 'Product ${widget.productId}';
///
///   @override
///   String get seoDescription => 'Details for product ${widget.productId}';
///
///   @override
///   String? get seoCanonicalUrl =>
///       'https://example.com/products/${widget.productId}';
///
///   @override
///   Widget build(BuildContext context) {
///     return Scaffold(...);
///   }
/// }
/// ```
mixin SeoAwarePage<T extends StatefulWidget> on State<T> {
  /// The page title (required)
  String get seoTitle;

  /// The page description (required)
  String get seoDescription;

  /// The canonical URL for this page
  String? get seoCanonicalUrl => null;

  /// The OG image URL
  String? get seoImage => null;

  /// Keywords for this page
  List<String>? get seoKeywords => null;

  /// Structured data schemas for this page
  List<JsonLdSchema>? get seoStructuredData => null;

  /// Whether this page should be indexed
  bool get seoIndexable => true;

  /// Whether to track page view automatically
  bool get seoTrackPageView => true;

  bool _seoApplied = false;

  @override
  void initState() {
    super.initState();
    _applySeo();
  }

  @override
  void didUpdateWidget(covariant T oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Re-apply if widget changed (e.g., different product ID)
    _seoApplied = false;
    _applySeo();
  }

  /// Apply SEO metadata. Called automatically on init.
  /// Can be called manually to refresh.
  void applySeo() {
    _seoApplied = false;
    _applySeo();
  }

  void _applySeo() {
    if (_seoApplied) return;
    if (!Webify.isInitialized) return;

    _seoApplied = true;

    final webify = Webify.instance;

    // Build robots
    final robots = seoIndexable ? 'index, follow' : 'noindex, follow';

    webify.updateMeta(
      title: seoTitle,
      description: seoDescription,
      canonicalUrl: seoCanonicalUrl,
      ogImage: seoImage,
      keywords: seoKeywords?.join(', '),
      robots: robots,
    );

    // Inject structured data
    final schemas = seoStructuredData;
    if (schemas != null) {
      for (final schema in schemas) {
        webify.injectJsonLd(schema.toJsonLdMinified());
      }
    }

    // Track page view
    if (seoTrackPageView) {
      webify.trackPageView(
        path: seoCanonicalUrl ?? webify.platform.currentPath,
        title: seoTitle,
      );
    }
  }
}

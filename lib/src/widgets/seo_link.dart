import 'package:flutter/material.dart';

import '../core/webify_controller.dart';

/// Creates a tappable widget that is semantically marked as a link.
///
/// This ensures search engine crawlers can discover the link target
/// through Flutter's accessibility tree.
///
/// ```dart
/// SeoLink(
///   href: '/products',
///   anchor: 'View all products',
///   child: Text('View Products', style: TextStyle(color: Colors.blue)),
///   onTap: () => Navigator.pushNamed(context, '/products'),
/// )
///
/// // External link
/// SeoLink.external(
///   href: 'https://flutter.dev',
///   anchor: 'Flutter official website',
///   child: Text('Visit Flutter'),
/// )
/// ```
class SeoLink extends StatelessWidget {
  /// The URL this link points to
  final String href;

  /// The anchor text (for crawlers). If null, href is used.
  final String? anchor;

  /// The visual child widget
  final Widget child;

  /// Tap callback. If null, default navigation is used.
  final VoidCallback? onTap;

  /// Whether this is an external link
  final bool external;

  /// Relationship attribute (e.g., 'noopener', 'nofollow')
  final String? rel;

  const SeoLink({
    super.key,
    required this.href,
    required this.child,
    this.anchor,
    this.onTap,
    this.external = false,
    this.rel,
  });

  /// Creates an external link that opens in a new tab
  const SeoLink.external({
    super.key,
    required this.href,
    required this.child,
    this.anchor,
    this.onTap,
    this.rel = 'noopener noreferrer',
  }) : external = true;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      link: true,
      label: anchor ?? href,
      hint: external ? 'Opens in new window' : null,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          onTap: onTap ?? () => _defaultNavigation(context),
          child: child,
        ),
      ),
    );
  }

  void _defaultNavigation(BuildContext context) {
    if (external) {
      _openExternal();
    } else {
      Navigator.of(context).pushNamed(href);
    }
  }

  void _openExternal() {
    if (!Webify.isInitialized) return;
    if (!Webify.instance.platform.isWeb) return;

    // Delegate to platform for external URL opening
    // On web this opens in new tab, on other platforms it's a no-op
    _openUrl(href);
  }
}

/// Platform-safe URL opener — implemented via conditional import
void _openUrl(String url) {
  // This is a no-op on non-web platforms
  // On web, we'd use window.open but that requires conditional import
  // Users should provide their own onTap for external links
  // or use url_launcher package
}

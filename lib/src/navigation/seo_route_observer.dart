import 'package:flutter/widgets.dart';

import '../core/webify_controller.dart';

/// A [NavigatorObserver] that automatically tracks page views
/// and triggers SEO updates when navigation occurs.
///
/// ```dart
/// MaterialApp(
///   navigatorObservers: [
///     SeoRouteObserver(
///       onRouteChanged: (routeName) {
///         debugPrint('Navigated to: $routeName');
///       },
///     ),
///   ],
/// )
/// ```
class SeoRouteObserver extends NavigatorObserver {
  /// Callback when the active route changes
  final void Function(String routeName)? onRouteChanged;

  /// Whether to automatically track page views on navigation
  final bool autoTrackPageViews;

  /// Whether to update the canonical URL on navigation
  final bool autoUpdateCanonical;

  SeoRouteObserver({
    this.onRouteChanged,
    this.autoTrackPageViews = true,
    this.autoUpdateCanonical = false,
  });

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPush(route, previousRoute);
    _handleRouteChange(route);
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    super.didReplace(newRoute: newRoute, oldRoute: oldRoute);
    if (newRoute != null) _handleRouteChange(newRoute);
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPop(route, previousRoute);
    if (previousRoute != null) _handleRouteChange(previousRoute);
  }

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didRemove(route, previousRoute);
    if (previousRoute != null) _handleRouteChange(previousRoute);
  }

  void _handleRouteChange(Route<dynamic> route) {
    final name = route.settings.name;
    if (name == null) return;

    // Notify callback
    onRouteChanged?.call(name);

    if (!Webify.isInitialized) return;

    // Auto track page view
    if (autoTrackPageViews) {
      Webify.instance.trackPageView(
        path: name,
        title: null, // Title is managed by SeoHead/SeoPage widgets
      );
    }

    // Auto update canonical
    if (autoUpdateCanonical) {
      final baseUrl = Webify.instance.config.baseUrl;
      if (baseUrl != null) {
        final cleanBase = baseUrl.endsWith('/')
            ? baseUrl.substring(0, baseUrl.length - 1)
            : baseUrl;
        final cleanPath = name.startsWith('/') ? name : '/$name';
        Webify.instance.platform.setCanonicalUrl('$cleanBase$cleanPath');
      }
    }
  }
}

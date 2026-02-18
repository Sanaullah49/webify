/// Abstract base for analytics providers.
///
/// Implement this to add custom analytics services.
///
/// ```dart
/// class MyAnalytics extends AnalyticsProvider {
///   @override
///   String get name => 'my_analytics';
///
///   @override
///   void initialize() { /* setup */ }
///
///   @override
///   void trackPageView({required String path, String? title, Map<String, dynamic>? parameters}) {
///     // send page view
///   }
///
///   @override
///   void trackEvent({required String name, Map<String, dynamic>? parameters}) {
///     // send event
///   }
///
///   @override
///   void dispose() { /* cleanup */ }
/// }
/// ```
abstract class AnalyticsProvider {
  /// Human-readable name of this provider
  String get name;

  /// Initialize the provider (inject scripts, etc.)
  void initialize();

  /// Track a page view
  void trackPageView({
    required String path,
    String? title,
    Map<String, dynamic>? parameters,
  });

  /// Track a custom event
  void trackEvent({required String name, Map<String, dynamic>? parameters});

  /// Set user properties
  void setUserProperties(Map<String, dynamic> properties) {}

  /// Cleanup resources
  void dispose() {}
}

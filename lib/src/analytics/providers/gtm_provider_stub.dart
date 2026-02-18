import '../seo_analytics.dart';

/// Stub GTM provider for non-web platforms.
class GTMProvider extends AnalyticsProvider {
  final String containerId;

  GTMProvider({required this.containerId});

  @override
  String get name => 'gtm';

  @override
  void initialize() {}

  @override
  void trackPageView({
    required String path,
    String? title,
    Map<String, dynamic>? parameters,
  }) {}

  @override
  void trackEvent({required String name, Map<String, dynamic>? parameters}) {}

  @override
  void dispose() {}
}

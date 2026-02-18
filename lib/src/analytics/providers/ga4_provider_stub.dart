import '../seo_analytics.dart';

/// Stub GA4 provider for non-web platforms — does nothing.
class GA4Provider extends AnalyticsProvider {
  final String measurementId;
  final bool sendPageViewOnInit;
  final Map<String, dynamic>? defaultParameters;

  GA4Provider({
    required this.measurementId,
    this.sendPageViewOnInit = false,
    this.defaultParameters,
  });

  @override
  String get name => 'ga4';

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
  void setUserProperties(Map<String, dynamic> properties) {}

  @override
  void dispose() {}
}

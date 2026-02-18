import '../seo_analytics.dart';

/// Stub Plausible provider for non-web platforms.
class PlausibleProvider extends AnalyticsProvider {
  final String domain;
  final String? apiHost;
  final bool hashMode;

  PlausibleProvider({
    required this.domain,
    this.apiHost,
    this.hashMode = false,
  });

  @override
  String get name => 'plausible';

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

import '../analytics/seo_analytics.dart';
import '../structured_data/schemas/organization.dart';

/// Global configuration for webify.
///
/// Pass this to [Webify.initialize] at app startup.
///
/// ```dart
/// Webify.initialize(
///   config: WebifyConfig(
///     baseUrl: 'https://myapp.com',
///     defaultTitle: 'My App',
///     titleTemplate: '%s | My App',
///   ),
/// );
/// ```
class WebifyConfig {
  /// Base URL of your website (e.g., 'https://myapp.com')
  final String? baseUrl;

  /// Default page title when none is specified
  final String? defaultTitle;

  /// Title template — use %s as placeholder for the page title
  /// e.g., '%s | My App' → 'About | My App'
  final String? titleTemplate;

  /// Default meta description
  final String? defaultDescription;

  /// Default Open Graph image URL
  final String? defaultOgImage;

  /// Default Twitter/X @username for twitter:site tag
  final String? twitterSite;

  /// Default language/locale (e.g., 'en_US')
  final String? locale;

  /// Default organization structured data injected on init
  final OrganizationSchema? defaultOrganization;

  /// Analytics providers to initialize
  final List<AnalyticsProvider> analyticsProviders;

  /// Whether to inject <noscript> fallback content automatically
  final bool enableNoscriptFallback;

  /// Whether to show debug information (debug overlay, console logs)
  final bool debugMode;

  /// Default robots directive (e.g., 'index, follow')
  final String? defaultRobots;

  const WebifyConfig({
    this.baseUrl,
    this.defaultTitle,
    this.titleTemplate,
    this.defaultDescription,
    this.defaultOgImage,
    this.twitterSite,
    this.locale,
    this.defaultOrganization,
    this.analyticsProviders = const [],
    this.enableNoscriptFallback = true,
    this.debugMode = false,
    this.defaultRobots,
  });

  /// Creates a copy with overridden values
  WebifyConfig copyWith({
    String? baseUrl,
    String? defaultTitle,
    String? titleTemplate,
    String? defaultDescription,
    String? defaultOgImage,
    String? twitterSite,
    String? locale,
    OrganizationSchema? defaultOrganization,
    List<AnalyticsProvider>? analyticsProviders,
    bool? enableNoscriptFallback,
    bool? debugMode,
    String? defaultRobots,
  }) {
    return WebifyConfig(
      baseUrl: baseUrl ?? this.baseUrl,
      defaultTitle: defaultTitle ?? this.defaultTitle,
      titleTemplate: titleTemplate ?? this.titleTemplate,
      defaultDescription: defaultDescription ?? this.defaultDescription,
      defaultOgImage: defaultOgImage ?? this.defaultOgImage,
      twitterSite: twitterSite ?? this.twitterSite,
      locale: locale ?? this.locale,
      defaultOrganization: defaultOrganization ?? this.defaultOrganization,
      analyticsProviders: analyticsProviders ?? this.analyticsProviders,
      enableNoscriptFallback:
          enableNoscriptFallback ?? this.enableNoscriptFallback,
      debugMode: debugMode ?? this.debugMode,
      defaultRobots: defaultRobots ?? this.defaultRobots,
    );
  }
}

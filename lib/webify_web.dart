/// Web-specific exports for webify_toolkit.
///
/// Import this instead of `webify.dart` when you only target web
/// and want access to web-specific analytics providers.
///
/// ```dart
/// import 'package:webify_toolkit/webify_web.dart';
///
/// Webify.initialize(
///   config: WebifyConfig(
///     analyticsProviders: [
///       GA4Provider(measurementId: 'G-XXXXXXXXXX'),
///       PlausibleProvider(domain: 'myapp.com'),
///       GTMProvider(containerId: 'GTM-XXXXXXX'),
///     ],
///   ),
/// );
/// ```
library;

// Web-specific analytics providers
export 'src/analytics/providers/ga4_provider.dart';
export 'src/analytics/providers/gtm_provider.dart';
export 'src/analytics/providers/plausible_provider.dart';
// Re-export everything from base
export 'webify.dart';

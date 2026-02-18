import 'package:flutter/foundation.dart';

import 'config.dart';
import 'platform/platform_factory.dart';
import 'platform/platform_interface.dart';

/// Central controller for all webify SEO operations.
///
/// Initialize once at app startup, then use throughout your app:
///
/// ```dart
/// void main() {
///   Webify.initialize(
///     config: WebifyConfig(
///       baseUrl: 'https://myapp.com',
///       defaultTitle: 'My App',
///       titleTemplate: '%s | My App',
///     ),
///   );
///   runApp(MyApp());
/// }
/// ```
///
/// Then use declarative widgets like [SeoHead] and [SeoPage],
/// or call methods directly:
///
/// ```dart
/// Webify.instance.updateMeta(title: 'About', description: '...');
/// ```
class Webify {
  // Singleton
  static Webify? _instance;

  /// Get the singleton instance.
  /// Throws if [initialize] hasn't been called.
  static Webify get instance {
    assert(
      _instance != null,
      'Webify.initialize() must be called before accessing Webify.instance. '
      'Call it in your main() before runApp().',
    );
    return _instance!;
  }

  /// Whether webify has been initialized
  static bool get isInitialized => _instance != null;

  // Internal state
  late final WebifyPlatform _platform;
  late final WebifyConfig _config;
  final Map<String, String> _currentMeta = {};
  String? _currentTitle;

  Webify._();

  /// Initialize webify with the given configuration.
  ///
  /// Must be called once before using any webify features.
  /// Typically called in `main()` before `runApp()`.
  ///
  /// ```dart
  /// void main() {
  ///   WidgetsFlutterBinding.ensureInitialized();
  ///   Webify.initialize(
  ///     config: WebifyConfig(
  ///       baseUrl: 'https://myapp.com',
  ///       defaultTitle: 'My App',
  ///       titleTemplate: '%s | My App',
  ///       analyticsProviders: [GA4Provider(measurementId: 'G-XXX')],
  ///     ),
  ///   );
  ///   runApp(MyApp());
  /// }
  /// ```
  static void initialize({required WebifyConfig config}) {
    final webify = Webify._();
    webify._platform = createPlatform();
    webify._config = config;

    _instance = webify;

    // Apply defaults
    webify._applyDefaults();

    // Log in debug mode
    if (config.debugMode) {
      debugPrint('[webify] Initialized');
      debugPrint(
        '[webify] Platform: ${webify._platform.isWeb ? "Web" : "Non-Web"}',
      );
      if (webify._platform.isWeb) {
        debugPrint('[webify] Renderer: ${webify._platform.rendererType.name}');
      }
    }
  }

  /// Reset the instance (useful for testing)
  @visibleForTesting
  static void reset() {
    _instance = null;
  }

  void _applyDefaults() {
    // Set default title
    if (_config.defaultTitle != null) {
      _platform.setTitle(_config.defaultTitle!);
    }

    // Set default description
    if (_config.defaultDescription != null) {
      _platform.setMetaTag('description', _config.defaultDescription!);
    }

    // Set default canonical
    if (_config.baseUrl != null) {
      _platform.setCanonicalUrl(_config.baseUrl!);
    }

    // Set default OG image
    if (_config.defaultOgImage != null) {
      _platform.setPropertyMetaTag('og:image', _config.defaultOgImage!);
    }

    // Set locale
    if (_config.locale != null) {
      _platform.setPropertyMetaTag('og:locale', _config.locale!);
    }

    // Set default robots
    if (_config.defaultRobots != null) {
      _platform.setMetaTag('robots', _config.defaultRobots!);
    }

    // Inject default organization schema
    if (_config.defaultOrganization != null) {
      _platform.injectJsonLd(
        _config.defaultOrganization!.toJsonLd(),
        id: 'webify-default-org',
      );
    }

    // Initialize analytics providers
    for (final provider in _config.analyticsProviders) {
      try {
        provider.initialize();
        if (_config.debugMode) {
          debugPrint(
            '[webify] Analytics provider initialized: '
            '${provider.runtimeType}',
          );
        }
      } catch (e) {
        debugPrint(
          '[webify] Failed to initialize analytics provider '
          '${provider.runtimeType}: $e',
        );
      }
    }
  }

  /// Update page meta tags.
  ///
  /// Call this when navigating to a new page, or use the [SeoHead] widget
  /// for declarative management.
  ///
  /// ```dart
  /// Webify.instance.updateMeta(
  ///   title: 'Product Name',
  ///   description: 'Amazing product description',
  ///   ogImage: 'https://example.com/product.png',
  /// );
  /// ```
  void updateMeta({
    String? title,
    String? description,
    String? keywords,
    String? canonicalUrl,
    String? author,
    // Open Graph
    String? ogTitle,
    String? ogDescription,
    String? ogImage,
    String? ogImageWidth,
    String? ogImageHeight,
    String? ogType,
    String? ogUrl,
    String? ogSiteName,
    // Twitter / X
    String? twitterCard,
    String? twitterTitle,
    String? twitterDescription,
    String? twitterImage,
    String? twitterSite,
    String? twitterCreator,
    // Robots
    String? robots,
    // Custom
    Map<String, String>? customMeta,
    Map<String, String>? customPropertyMeta,
  }) {
    // Title
    if (title != null) {
      final fullTitle = _config.titleTemplate != null
          ? _config.titleTemplate!.replaceAll('%s', title)
          : title;
      _platform.setTitle(fullTitle);
      _currentTitle = fullTitle;
    }

    // Standard meta tags
    _setIfNotNull('description', description);
    _setIfNotNull('keywords', keywords);
    _setIfNotNull('author', author);
    _setIfNotNull('robots', robots);

    // Canonical
    if (canonicalUrl != null) {
      _platform.setCanonicalUrl(canonicalUrl);
    }

    // Open Graph
    _setPropertyIfNotNull('og:title', ogTitle ?? title);
    _setPropertyIfNotNull('og:description', ogDescription ?? description);
    _setPropertyIfNotNull('og:image', ogImage);
    _setPropertyIfNotNull('og:image:width', ogImageWidth);
    _setPropertyIfNotNull('og:image:height', ogImageHeight);
    _setPropertyIfNotNull('og:type', ogType);
    _setPropertyIfNotNull('og:url', ogUrl ?? canonicalUrl);
    _setPropertyIfNotNull('og:site_name', ogSiteName);

    // Twitter
    _setIfNotNull('twitter:card', twitterCard);
    _setIfNotNull('twitter:title', twitterTitle ?? ogTitle ?? title);
    _setIfNotNull(
      'twitter:description',
      twitterDescription ?? ogDescription ?? description,
    );
    _setIfNotNull('twitter:image', twitterImage ?? ogImage);
    _setIfNotNull('twitter:site', twitterSite ?? _config.twitterSite);
    _setIfNotNull('twitter:creator', twitterCreator);

    // Custom name-based meta tags
    customMeta?.forEach((name, content) {
      _platform.setMetaTag(name, content);
      _currentMeta[name] = content;
    });

    // Custom property-based meta tags
    customPropertyMeta?.forEach((property, content) {
      _platform.setPropertyMetaTag(property, content);
      _currentMeta[property] = content;
    });

    // Debug logging
    if (_config.debugMode) {
      debugPrint(
        '[webify] Meta updated: title="$title", '
        'description="${description?.substring(0, (description.length > 50 ? 50 : description.length))}..."',
      );
    }
  }

  void _setIfNotNull(String name, String? content) {
    if (content != null) {
      _platform.setMetaTag(name, content);
      _currentMeta[name] = content;
    }
  }

  void _setPropertyIfNotNull(String property, String? content) {
    if (content != null) {
      _platform.setPropertyMetaTag(property, content);
      _currentMeta[property] = content;
    }
  }

  /// Inject JSON-LD structured data.
  ///
  /// ```dart
  /// Webify.instance.injectJsonLd(
  ///   ProductSchema(name: 'Widget', ...).toJsonLd(),
  /// );
  /// ```
  void injectJsonLd(String jsonLd, {String? id}) {
    _platform.injectJsonLd(jsonLd, id: id);

    if (_config.debugMode) {
      debugPrint('[webify] JSON-LD injected${id != null ? " (id: $id)" : ""}');
    }
  }

  /// Remove JSON-LD structured data by id or @type.
  void removeJsonLd({String? id, String? type}) {
    _platform.removeJsonLd(id: id, type: type);
  }

  /// Inject <noscript> fallback content.
  ///
  /// This content is visible to crawlers that don't execute JavaScript
  /// and to users with JavaScript disabled.
  void injectNoscriptFallback({
    required String title,
    String? description,
    String? bodyHtml,
    List<NoscriptLink>? links,
  }) {
    final buffer = StringBuffer();
    buffer.writeln('<h1>${_sanitizeHtml(title)}</h1>');

    if (description != null) {
      buffer.writeln('<p>${_sanitizeHtml(description)}</p>');
    }

    if (links != null && links.isNotEmpty) {
      buffer.writeln('<nav><ul>');
      for (final link in links) {
        buffer.writeln(
          '<li><a href="${_sanitizeHtml(link.href)}">'
          '${_sanitizeHtml(link.text)}</a></li>',
        );
      }
      buffer.writeln('</ul></nav>');
    }

    if (bodyHtml != null) {
      buffer.writeln(bodyHtml);
    }

    _platform.injectNoscriptContent(buffer.toString());
  }

  /// Track a page view across all configured analytics providers.
  void trackPageView({
    required String path,
    String? title,
    Map<String, dynamic>? parameters,
  }) {
    for (final provider in _config.analyticsProviders) {
      try {
        provider.trackPageView(
          path: path,
          title: title,
          parameters: parameters,
        );
      } catch (e) {
        if (_config.debugMode) {
          debugPrint('[webify] Analytics trackPageView error: $e');
        }
      }
    }
  }

  /// Track a custom event across all configured analytics providers.
  void trackEvent({required String name, Map<String, dynamic>? parameters}) {
    for (final provider in _config.analyticsProviders) {
      try {
        provider.trackEvent(name: name, parameters: parameters);
      } catch (e) {
        if (_config.debugMode) {
          debugPrint('[webify] Analytics trackEvent error: $e');
        }
      }
    }
  }

  /// Get the underlying platform implementation (for advanced use)
  WebifyPlatform get platform => _platform;

  /// Get the current configuration
  WebifyConfig get config => _config;

  /// Get the current page title
  String? get currentTitle => _currentTitle;

  /// Get all currently set meta tags
  Map<String, String> get currentMeta => Map.unmodifiable(_currentMeta);

  /// Basic HTML sanitization to prevent XSS in injected content
  String _sanitizeHtml(String input) {
    return input
        .replaceAll('&', '&amp;')
        .replaceAll('<', '&lt;')
        .replaceAll('>', '&gt;')
        .replaceAll('"', '&quot;')
        .replaceAll("'", '&#x27;');
  }
}

/// A link entry for noscript fallback content.
class NoscriptLink {
  /// The URL this link points to
  final String href;

  /// The visible link text
  final String text;

  /// Optional aria-label for accessibility
  final String? ariaLabel;

  /// Optional rel attribute (e.g., 'noopener', 'nofollow')
  final String? rel;

  const NoscriptLink({
    required this.href,
    required this.text,
    this.ariaLabel,
    this.rel,
  });
}

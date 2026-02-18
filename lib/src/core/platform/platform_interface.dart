/// Abstract interface for platform-specific operations.
///
/// On web: manipulates the real DOM (meta tags, scripts, etc.)
/// On mobile/desktop: safe no-ops that do nothing
abstract class WebifyPlatform {
  /// Whether the current platform is web
  bool get isWeb;

  /// Get the current renderer type (CanvasKit, HTML, or unknown)
  RendererType get rendererType;

  /// Get the current full URL
  String get currentUrl;

  /// Get the current path (e.g., /products/123)
  String get currentPath;

  /// Set the document title
  void setTitle(String title);

  /// Set a `<meta name="..." content="...">` tag
  void setMetaTag(String name, String content);

  /// Set a `<meta property="..." content="...">` tag (for OG tags)
  void setPropertyMetaTag(String property, String content);

  /// Remove a meta tag by name or property
  void removeMetaTag(String nameOrProperty);

  /// Set the canonical URL `<link rel="canonical" href="...">`
  void setCanonicalUrl(String url);

  /// Set an arbitrary `<link>` tag
  void setLinkTag(Map<String, String> attributes);

  /// Remove a `<link>` tag matching the given attributes
  void removeLinkTag(Map<String, String> attributes);

  /// Inject JSON-LD structured data into the document head.
  /// Automatically replaces existing JSON-LD with the same `@type`.
  void injectJsonLd(String jsonLd, {String? id});

  /// Remove JSON-LD by id or `@type`
  void removeJsonLd({String? id, String? type});

  /// Inject `<noscript>` fallback content into the document body
  void injectNoscriptContent(String html);

  /// Inject an arbitrary `<script>` tag
  void injectScript({
    String? src,
    String? content,
    bool async = false,
    bool defer = false,
    Map<String, String>? attributes,
  });

  /// Get the content of a meta tag by name
  String? getMetaContent(String name);

  /// Get all current meta tags as a map
  Map<String, String> getAllMeta();
}

/// The type of renderer Flutter is using on web
enum RendererType {
  /// CanvasKit (Skia-based) — renders to canvas, invisible to crawlers
  canvasKit,

  /// HTML renderer — renders to DOM elements, partially visible
  html,

  /// Could not detect the renderer
  unknown,

  /// Not running on web
  notWeb,
}

import 'platform_interface.dart';

/// No-op implementation for non-web platforms.
///
/// Every method safely does nothing — this ensures the package
/// never crashes on iOS, Android, macOS, Linux, or Windows.
class StubPlatform implements WebifyPlatform {
  @override
  bool get isWeb => false;

  @override
  RendererType get rendererType => RendererType.notWeb;

  @override
  String get currentUrl => '';

  @override
  String get currentPath => '';

  @override
  void setTitle(String title) {}

  @override
  void setMetaTag(String name, String content) {}

  @override
  void setPropertyMetaTag(String property, String content) {}

  @override
  void removeMetaTag(String nameOrProperty) {}

  @override
  void setCanonicalUrl(String url) {}

  @override
  void setLinkTag(Map<String, String> attributes) {}

  @override
  void removeLinkTag(Map<String, String> attributes) {}

  @override
  void injectJsonLd(String jsonLd, {String? id}) {}

  @override
  void removeJsonLd({String? id, String? type}) {}

  @override
  void injectNoscriptContent(String html) {}

  @override
  void injectScript({
    String? src,
    String? content,
    bool async = false,
    bool defer = false,
    Map<String, String>? attributes,
  }) {}

  @override
  String? getMetaContent(String name) => null;

  @override
  Map<String, String> getAllMeta() => {};
}

/// Factory function — called by conditional import on non-web
WebifyPlatform createPlatform() => StubPlatform();

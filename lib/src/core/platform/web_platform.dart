import 'dart:convert';
import 'dart:js_interop';
import 'dart:js_interop_unsafe';

import 'package:web/web.dart' as html;

import 'platform_interface.dart';

/// Real web implementation that manipulates the browser DOM.
class WebPlatform implements WebifyPlatform {
  @override
  bool get isWeb => true;

  @override
  RendererType get rendererType {
    try {
      final flutterView = html.document.querySelector('flutter-view');
      if (flutterView != null) {
        final shadowRoot = flutterView.shadowRoot;
        if (shadowRoot != null) {
          final canvas = shadowRoot.querySelector('canvas');
          if (canvas != null) return RendererType.canvasKit;
          final fltElements = shadowRoot.querySelector('[class^="flt-"]');
          if (fltElements != null) return RendererType.html;
        }
      }

      final glassPane = html.document.querySelector('flt-glass-pane');
      if (glassPane != null) {
        final shadow = glassPane.shadowRoot;
        if (shadow != null) {
          final canvas = shadow.querySelector('canvas');
          if (canvas != null) return RendererType.canvasKit;
          return RendererType.html;
        }
      }

      return RendererType.unknown;
    } catch (_) {
      return RendererType.unknown;
    }
  }

  @override
  String get currentUrl {
    try {
      return html.window.location.href;
    } catch (_) {
      return '';
    }
  }

  @override
  String get currentPath {
    try {
      return html.window.location.pathname;
    } catch (_) {
      return '/';
    }
  }

  @override
  void setTitle(String title) {
    html.document.title = title;
  }

  @override
  void setMetaTag(String name, String content) {
    _setMeta('name', name, content);
  }

  @override
  void setPropertyMetaTag(String property, String content) {
    _setMeta('property', property, content);
  }

  void _setMeta(String attribute, String value, String content) {
    final head = html.document.head;
    if (head == null) return;

    final selector = 'meta[$attribute="$value"]';
    var element = head.querySelector(selector);

    if (element == null) {
      element = html.document.createElement('meta');
      element.setAttribute(attribute, value);
      head.append(element);
    }

    element.setAttribute('content', content);
  }

  @override
  void removeMetaTag(String nameOrProperty) {
    final head = html.document.head;
    if (head == null) return;

    head.querySelector('meta[name="$nameOrProperty"]')?.remove();
    head.querySelector('meta[property="$nameOrProperty"]')?.remove();
  }

  @override
  void setCanonicalUrl(String url) {
    final head = html.document.head;
    if (head == null) return;

    var link = head.querySelector('link[rel="canonical"]');

    if (link == null) {
      link = html.document.createElement('link');
      link.setAttribute('rel', 'canonical');
      head.append(link);
    }

    link.setAttribute('href', url);
  }

  @override
  void setLinkTag(Map<String, String> attributes) {
    final head = html.document.head;
    if (head == null) return;

    final selector = attributes.entries
        .map((e) => 'link[${e.key}="${e.value}"]')
        .join('');

    final existing = head.querySelector(selector);
    if (existing != null) return;

    final link = html.document.createElement('link');
    attributes.forEach((key, value) {
      link.setAttribute(key, value);
    });
    head.append(link);
  }

  @override
  void removeLinkTag(Map<String, String> attributes) {
    final head = html.document.head;
    if (head == null) return;

    final selector = attributes.entries
        .map((e) => 'link[${e.key}="${e.value}"]')
        .join('');

    head.querySelector(selector)?.remove();
  }

  @override
  void injectJsonLd(String jsonLd, {String? id}) {
    final head = html.document.head;
    if (head == null) return;

    // Remove existing with same id
    if (id != null) {
      head.querySelector('script[data-webify-id="$id"]')?.remove();
    } else {
      // Remove existing with same @type
      try {
        final newData = jsonDecode(jsonLd) as Map<String, dynamic>;
        final newType = newData['@type'] as String?;

        if (newType != null) {
          final existingScripts = head.querySelectorAll(
            'script[type="application/ld+json"]',
          );

          for (var i = 0; i < existingScripts.length; i++) {
            final node = existingScripts.item(i);
            if (node == null) continue;

            // Cast Node to Element to access properties
            final scriptElement = node as html.HTMLScriptElement;

            try {
              final existingData =
                  jsonDecode(scriptElement.text) as Map<String, dynamic>;
              if (existingData['@type'] == newType) {
                scriptElement.remove();
                break;
              }
            } catch (_) {
              continue;
            }
          }
        }
      } catch (_) {}
    }

    final script =
        html.document.createElement('script') as html.HTMLScriptElement;
    script.type = 'application/ld+json';
    script.text = jsonLd;
    if (id != null) {
      script.setAttribute('data-webify-id', id);
    }
    script.setAttribute('data-webify', 'true');
    head.append(script);
  }

  @override
  void removeJsonLd({String? id, String? type}) {
    final head = html.document.head;
    if (head == null) return;

    if (id != null) {
      head.querySelector('script[data-webify-id="$id"]')?.remove();
      return;
    }

    if (type != null) {
      final scripts = head.querySelectorAll(
        'script[type="application/ld+json"]',
      );

      for (var i = 0; i < scripts.length; i++) {
        final node = scripts.item(i);
        if (node == null) continue;

        final scriptElement = node as html.HTMLScriptElement;

        try {
          final data = jsonDecode(scriptElement.text) as Map<String, dynamic>;
          if (data['@type'] == type) {
            scriptElement.remove();
            return;
          }
        } catch (_) {
          continue;
        }
      }
    }
  }

  @override
  void injectNoscriptContent(String htmlContent) {
    final body = html.document.body;
    if (body == null) return;

    // Remove existing webify noscript
    body.querySelector('noscript[data-webify]')?.remove();

    final noscript = html.document.createElement('noscript');
    noscript.setAttribute('data-webify', 'true');

    // Use dart:js_interop_unsafe to set innerHTML
    // package:web's innerHTML setter expects TrustedHTML in strict CSP
    // Using the [] operator from js_interop_unsafe bypasses this
    (noscript as JSObject)['innerHTML'] = htmlContent.toJS;

    // Insert at the beginning of body
    if (body.hasChildNodes()) {
      body.insertBefore(noscript, body.firstChild);
    } else {
      body.append(noscript);
    }
  }

  @override
  void injectScript({
    String? src,
    String? content,
    bool async = false,
    bool defer = false,
    Map<String, String>? attributes,
  }) {
    final head = html.document.head;
    if (head == null) return;

    final script =
        html.document.createElement('script') as html.HTMLScriptElement;

    if (src != null) script.src = src;
    if (content != null) script.text = content;
    if (async) script.async = true;
    if (defer) script.defer = true;

    attributes?.forEach((key, value) {
      script.setAttribute(key, value);
    });

    script.setAttribute('data-webify', 'true');
    head.append(script);
  }

  @override
  String? getMetaContent(String name) {
    final head = html.document.head;
    if (head == null) return null;

    // querySelector returns Element? which has getAttribute
    final element = head.querySelector('meta[name="$name"]');
    if (element != null) {
      return element.getAttribute('content');
    }

    final propElement = head.querySelector('meta[property="$name"]');
    return propElement?.getAttribute('content');
  }

  @override
  Map<String, String> getAllMeta() {
    final head = html.document.head;
    if (head == null) return {};

    final result = <String, String>{};
    final metas = head.querySelectorAll('meta');

    for (var i = 0; i < metas.length; i++) {
      final node = metas.item(i);
      if (node == null) continue;

      // querySelectorAll returns NodeList with Node items
      // We must cast Node to Element to use getAttribute
      if (node.nodeType != html.Node.ELEMENT_NODE) continue;
      final element = node as html.Element;

      final name =
          element.getAttribute('name') ?? element.getAttribute('property');
      final content = element.getAttribute('content');

      if (name != null && name.isNotEmpty && content != null) {
        result[name] = content;
      }
    }

    return result;
  }
}

/// Factory function — called by conditional import on web
WebifyPlatform createPlatform() => WebPlatform();

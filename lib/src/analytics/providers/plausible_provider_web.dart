import 'dart:js_interop';
import 'dart:js_interop_unsafe';

import 'package:web/web.dart' as html;

import '../seo_analytics.dart';

/// Plausible Analytics provider for Flutter Web.
/// Privacy-focused, lightweight, no cookies, GDPR/CCPA compliant.
class PlausibleProvider extends AnalyticsProvider {
  final String domain;
  final String? apiHost;
  final bool hashMode;
  bool _initialized = false;

  PlausibleProvider({
    required this.domain,
    this.apiHost,
    this.hashMode = false,
  });

  @override
  String get name => 'plausible';

  @override
  void initialize() {
    if (_initialized) return;

    final host = apiHost ?? 'https://plausible.io';
    final scriptPath = hashMode ? '/js/script.hash.js' : '/js/script.js';

    final script =
        html.document.createElement('script') as html.HTMLScriptElement;
    script.defer = true;
    script.setAttribute('data-domain', domain);
    script.src = '$host$scriptPath';

    html.document.head?.append(script);

    // Define plausible function for manual events
    final initScript =
        html.document.createElement('script') as html.HTMLScriptElement;
    initScript.text = '''
      window.plausible = window.plausible || function() {
        (window.plausible.q = window.plausible.q || []).push(arguments);
      };
    ''';
    html.document.head?.append(initScript);

    _initialized = true;
  }

  @override
  void trackPageView({
    required String path,
    String? title,
    Map<String, dynamic>? parameters,
  }) {
    if (!_initialized) return;

    try {
      final props = <String, dynamic>{
        'u': '${html.window.location.origin}$path',
        ...?parameters,
      };

      final plausibleFn = (html.window as JSObject)['plausible'] as JSFunction?;
      if (plausibleFn != null) {
        plausibleFn.callAsFunction(null, 'pageview'.toJS, props.jsify());
      }
    } catch (_) {}
  }

  @override
  void trackEvent({required String name, Map<String, dynamic>? parameters}) {
    if (!_initialized) return;

    try {
      final plausibleFn = (html.window as JSObject)['plausible'] as JSFunction?;
      if (plausibleFn != null) {
        if (parameters != null && parameters.isNotEmpty) {
          plausibleFn.callAsFunction(
            null,
            name.toJS,
            <String, dynamic>{'props': parameters}.jsify(),
          );
        } else {
          plausibleFn.callAsFunction(null, name.toJS);
        }
      }
    } catch (_) {}
  }

  @override
  void dispose() {}
}

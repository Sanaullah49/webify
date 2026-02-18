import 'dart:js_interop';
import 'dart:js_interop_unsafe';

import 'package:web/web.dart' as html;

import '../seo_analytics.dart';

/// Google Analytics 4 provider for Flutter Web.
class GA4Provider extends AnalyticsProvider {
  final String measurementId;
  final bool sendPageViewOnInit;
  final Map<String, dynamic>? defaultParameters;
  bool _initialized = false;

  GA4Provider({
    required this.measurementId,
    this.sendPageViewOnInit = false,
    this.defaultParameters,
  });

  @override
  String get name => 'ga4';

  @override
  void initialize() {
    if (_initialized) return;

    // Inject gtag.js script
    final script1 =
        html.document.createElement('script') as html.HTMLScriptElement;
    script1.async = true;
    script1.src = 'https://www.googletagmanager.com/gtag/js?id=$measurementId';
    html.document.head?.append(script1);

    // Inject gtag config
    final script2 =
        html.document.createElement('script') as html.HTMLScriptElement;
    script2.text =
        '''
      window.dataLayer = window.dataLayer || [];
      function gtag(){dataLayer.push(arguments);}
      gtag('js', new Date());
      gtag('config', '$measurementId', {
        send_page_view: ${sendPageViewOnInit ? 'true' : 'false'}
      });
    ''';
    html.document.head?.append(script2);

    _initialized = true;
  }

  @override
  void trackPageView({
    required String path,
    String? title,
    Map<String, dynamic>? parameters,
  }) {
    if (!_initialized) return;

    final params = <String, dynamic>{
      'page_path': path,
      if (title != null) 'page_title': title,
      ...?defaultParameters,
      ...?parameters,
    };

    _callGtag('event', 'page_view', params);
  }

  @override
  void trackEvent({required String name, Map<String, dynamic>? parameters}) {
    if (!_initialized) return;

    final params = <String, dynamic>{...?defaultParameters, ...?parameters};

    _callGtag('event', name, params);
  }

  @override
  void setUserProperties(Map<String, dynamic> properties) {
    if (!_initialized) return;
    _callGtag('set', 'user_properties', properties);
  }

  void _callGtag(String command, String target, Map<String, dynamic> params) {
    try {
      final gtagFn = (html.window as JSObject)['gtag'] as JSFunction?;
      if (gtagFn != null) {
        gtagFn.callAsFunction(null, command.toJS, target.toJS, params.jsify());
      }
    } catch (_) {
      // gtag not loaded yet
    }
  }

  @override
  void dispose() {}
}

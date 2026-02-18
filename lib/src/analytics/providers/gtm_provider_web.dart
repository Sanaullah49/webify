import 'dart:js_interop';
import 'dart:js_interop_unsafe';

import 'package:web/web.dart' as html;

import '../seo_analytics.dart';

/// Google Tag Manager provider for Flutter Web.
class GTMProvider extends AnalyticsProvider {
  final String containerId;
  bool _initialized = false;

  GTMProvider({required this.containerId});

  @override
  String get name => 'gtm';

  @override
  void initialize() {
    if (_initialized) return;

    final script =
        html.document.createElement('script') as html.HTMLScriptElement;
    script.text =
        '''
      (function(w,d,s,l,i){w[l]=w[l]||[];w[l].push({'gtm.start':
      new Date().getTime(),event:'gtm.js'});var f=d.getElementsByTagName(s)[0],
      j=d.createElement(s),dl=l!='dataLayer'?'&l='+l:'';j.async=true;j.src=
      'https://www.googletagmanager.com/gtm.js?id='+i+dl;f.parentNode.insertBefore(j,f);
      })(window,document,'script','dataLayer','$containerId');
    ''';
    html.document.head?.append(script);

    final noscript = html.document.createElement('noscript');
    final iframeHtml =
        '<iframe src="https://www.googletagmanager.com/ns.html?id=$containerId" '
        'height="0" width="0" style="display:none;visibility:hidden"></iframe>';
    (noscript as JSObject)['innerHTML'] = iframeHtml.toJS;

    final body = html.document.body;
    if (body != null) {
      if (body.hasChildNodes()) {
        body.insertBefore(noscript, body.firstChild);
      } else {
        body.append(noscript);
      }
    }

    _initialized = true;
  }

  @override
  void trackPageView({
    required String path,
    String? title,
    Map<String, dynamic>? parameters,
  }) {
    if (!_initialized) return;

    _pushToDataLayer({
      'event': 'page_view',
      'page_path': path,
      if (title != null) 'page_title': title,
      ...?parameters,
    });
  }

  @override
  void trackEvent({required String name, Map<String, dynamic>? parameters}) {
    if (!_initialized) return;

    _pushToDataLayer({'event': name, ...?parameters});
  }

  void _pushToDataLayer(Map<String, dynamic> data) {
    try {
      // Get window.dataLayer as a JSObject, then call push on it
      final windowObj = html.window as JSObject;
      final dataLayer = windowObj['dataLayer'] as JSObject?;

      if (dataLayer != null) {
        // Call the push method on the JS array object
        dataLayer.callMethod('push'.toJS, data.jsify());
      }
    } catch (_) {}
  }

  @override
  void dispose() {}
}

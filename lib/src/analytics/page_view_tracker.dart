import 'package:flutter/widgets.dart';

import '../core/webify_controller.dart';

/// Mixin that automatically tracks page views when
/// a StatefulWidget is shown.
///
/// ```dart
/// class _MyPageState extends State<MyPage> with PageViewTracker {
///   @override
///   String get trackingPath => '/my-page';
///
///   @override
///   String get trackingTitle => 'My Page';
/// }
/// ```
mixin PageViewTracker<T extends StatefulWidget> on State<T> {
  /// The path to track (e.g., '/products/123')
  String get trackingPath;

  /// The page title to track
  String? get trackingTitle => null;

  /// Additional tracking parameters
  Map<String, dynamic>? get trackingParameters => null;

  /// Whether to track on init (default: true)
  bool get trackOnInit => true;

  bool _tracked = false;

  @override
  void initState() {
    super.initState();
    if (trackOnInit) {
      _trackPageView();
    }
  }

  /// Manually trigger a page view track
  void trackPageView() => _trackPageView();

  void _trackPageView() {
    if (_tracked) return;
    _tracked = true;

    if (Webify.isInitialized) {
      Webify.instance.trackPageView(
        path: trackingPath,
        title: trackingTitle,
        parameters: trackingParameters,
      );
    }
  }
}

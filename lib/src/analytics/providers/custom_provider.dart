import '../seo_analytics.dart';

/// A custom analytics provider using callback functions.
///
/// Use this when you have a simple analytics need without
/// creating a full provider class.
///
/// ```dart
/// CustomProvider(
///   providerName: 'my_tracker',
///   onInitialize: () => print('init'),
///   onPageView: (path, title, params) => print('view: $path'),
///   onEvent: (name, params) => print('event: $name'),
/// )
/// ```
class CustomProvider extends AnalyticsProvider {
  final String providerName;
  final void Function()? onInitialize;
  final void Function(String path, String? title, Map<String, dynamic>? params)?
  onPageView;
  final void Function(String name, Map<String, dynamic>? params)? onEvent;
  final void Function()? onDispose;

  CustomProvider({
    required this.providerName,
    this.onInitialize,
    this.onPageView,
    this.onEvent,
    this.onDispose,
  });

  @override
  String get name => providerName;

  @override
  void initialize() => onInitialize?.call();

  @override
  void trackPageView({
    required String path,
    String? title,
    Map<String, dynamic>? parameters,
  }) {
    onPageView?.call(path, title, parameters);
  }

  @override
  void trackEvent({required String name, Map<String, dynamic>? parameters}) {
    onEvent?.call(name, parameters);
  }

  @override
  void dispose() => onDispose?.call();
}

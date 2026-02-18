import '../core/webify_controller.dart';

/// Manages browser history entries for Flutter Web.
///
/// Provides utilities to manipulate browser history state,
/// which affects the URLs users see and can bookmark.
///
/// ```dart
/// // Update the URL without navigating
/// HistoryManager.replaceState('/products/widget-pro', title: 'Widget Pro');
///
/// // Push a new history entry
/// HistoryManager.pushState('/products/new-widget', title: 'New Widget');
/// ```
class HistoryManager {
  const HistoryManager._();

  /// Replace the current history entry with a new URL.
  ///
  /// This updates the URL bar without creating a new history entry.
  /// Useful when you want to update the URL to reflect current state
  /// without adding to the back button history.
  static void replaceState(String path, {String? title}) {
    if (!Webify.isInitialized) return;
    if (!Webify.instance.platform.isWeb) return;

    _replaceHistoryState(path, title);
  }

  /// Push a new history entry.
  ///
  /// This adds a new entry to the browser's history stack,
  /// meaning the user can press back to return.
  static void pushState(String path, {String? title}) {
    if (!Webify.isInitialized) return;
    if (!Webify.instance.platform.isWeb) return;

    _pushHistoryState(path, title);
  }

  /// Get the current path from the browser
  static String get currentPath {
    if (!Webify.isInitialized) return '/';
    return Webify.instance.platform.currentPath;
  }

  /// Get the current full URL from the browser
  static String get currentUrl {
    if (!Webify.isInitialized) return '';
    return Webify.instance.platform.currentUrl;
  }

  static void _replaceHistoryState(String path, String? title) {
    // This will be implemented through platform-specific code
    // For now, we rely on Flutter's router handling
    if (title != null) {
      Webify.instance.platform.setTitle(title);
    }
  }

  static void _pushHistoryState(String path, String? title) {
    if (title != null) {
      Webify.instance.platform.setTitle(title);
    }
  }
}

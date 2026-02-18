/// A single entry in a sitemap.
///
/// ```dart
/// SitemapEntry(
///   path: '/products/widget',
///   priority: 0.8,
///   changeFrequency: ChangeFrequency.weekly,
///   lastModified: DateTime(2025, 6, 1),
/// )
/// ```
class SitemapEntry {
  /// The URL path (e.g., '/products/widget')
  final String path;

  /// Priority of this URL relative to other URLs on your site.
  /// Valid values range from 0.0 to 1.0
  final double priority;

  /// How frequently the page is likely to change
  final ChangeFrequency changeFrequency;

  /// The date of last modification
  final DateTime? lastModified;

  const SitemapEntry({
    required this.path,
    this.priority = 0.5,
    this.changeFrequency = ChangeFrequency.weekly,
    this.lastModified,
  }) : assert(priority >= 0.0 && priority <= 1.0);

  @override
  String toString() => 'SitemapEntry(path: $path, priority: $priority)';
}

/// How frequently a page is likely to change.
///
/// This value provides general information to search engines
/// and may not correlate exactly to how often they crawl the page.
enum ChangeFrequency {
  always('always'),
  hourly('hourly'),
  daily('daily'),
  weekly('weekly'),
  monthly('monthly'),
  yearly('yearly'),
  never('never');

  final String value;
  const ChangeFrequency(this.value);
}

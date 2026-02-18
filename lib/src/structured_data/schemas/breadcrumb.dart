import '../json_ld.dart';

/// Schema.org BreadcrumbList structured data.
///
/// Shows breadcrumb navigation in Google Search results.
///
/// ```dart
/// BreadcrumbSchema(items: [
///   BreadcrumbItem(name: 'Home', url: 'https://example.com'),
///   BreadcrumbItem(name: 'Products', url: 'https://example.com/products'),
///   BreadcrumbItem(name: 'Widget Pro'), // Last item — no URL needed
/// ])
/// ```
///
/// See: https://schema.org/BreadcrumbList
class BreadcrumbSchema extends JsonLdSchema {
  final List<BreadcrumbItem> items;

  const BreadcrumbSchema({required this.items});

  @override
  Map<String, dynamic> toMap() => {
    '@type': 'BreadcrumbList',
    'itemListElement': items.asMap().entries.map((entry) {
      final index = entry.key;
      final item = entry.value;
      return {
        '@type': 'ListItem',
        'position': index + 1,
        'name': item.name,
        if (item.url != null) 'item': item.url,
      };
    }).toList(),
  };
}

/// A single breadcrumb item.
class BreadcrumbItem {
  final String name;
  final String? url;

  const BreadcrumbItem({required this.name, this.url});
}

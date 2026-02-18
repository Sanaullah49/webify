import '../json_ld.dart';

/// Schema.org WebSite structured data.
///
/// Tells Google about your site and enables sitelinks search box.
///
/// ```dart
/// WebsiteSchema(
///   name: 'My App',
///   url: 'https://myapp.com',
///   enableSiteSearch: true,
///   searchUrlTemplate: 'https://myapp.com/search?q={search_term_string}',
/// )
/// ```
///
/// See: https://schema.org/WebSite
class WebsiteSchema extends JsonLdSchema {
  final String name;
  final String url;
  final String? description;
  final String? alternateName;
  final bool enableSiteSearch;
  final String? searchUrlTemplate;
  final String? inLanguage;

  const WebsiteSchema({
    required this.name,
    required this.url,
    this.description,
    this.alternateName,
    this.enableSiteSearch = false,
    this.searchUrlTemplate,
    this.inLanguage,
  });

  @override
  Map<String, dynamic> toMap() {
    final map = <String, dynamic>{
      '@type': 'WebSite',
      'name': name,
      'url': url,
      if (description != null) 'description': description,
      if (alternateName != null) 'alternateName': alternateName,
      if (inLanguage != null) 'inLanguage': inLanguage,
    };

    if (enableSiteSearch && searchUrlTemplate != null) {
      map['potentialAction'] = {
        '@type': 'SearchAction',
        'target': {'@type': 'EntryPoint', 'urlTemplate': searchUrlTemplate},
        'query-input': 'required name=search_term_string',
      };
    }

    return map;
  }
}

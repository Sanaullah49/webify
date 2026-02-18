import '../json_ld.dart';

/// Custom JSON-LD schema for types not covered by built-in schemas.
///
/// Pass any valid Schema.org data as a map.
///
/// ```dart
/// CustomSchema(data: {
///   '@type': 'SoftwareApplication',
///   'name': 'My App',
///   'operatingSystem': 'Web',
///   'applicationCategory': 'DeveloperApplication',
///   'offers': {
///     '@type': 'Offer',
///     'price': '0',
///     'priceCurrency': 'USD',
///   },
/// })
/// ```
class CustomSchema extends JsonLdSchema {
  final Map<String, dynamic> data;

  const CustomSchema({required this.data});

  @override
  Map<String, dynamic> toMap() => Map<String, dynamic>.from(data);
}

/// Helper to create a graph of multiple schemas in one JSON-LD block.
///
/// ```dart
/// SchemaGraph(schemas: [
///   OrganizationSchema(name: 'My Co'),
///   WebsiteSchema(name: 'My Site', url: 'https://...'),
/// ])
/// ```
class SchemaGraph extends JsonLdSchema {
  final List<JsonLdSchema> schemas;

  const SchemaGraph({required this.schemas});

  @override
  Map<String, dynamic> toMap() => {
    '@graph': schemas.map((s) => s.toMap()).toList(),
  };
}

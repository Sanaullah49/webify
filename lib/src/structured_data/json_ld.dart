import 'dart:convert';

/// Base class for all JSON-LD structured data schemas.
///
/// Extend this to create custom schema types, or use the
/// built-in schemas like [OrganizationSchema], [ProductSchema], etc.
///
/// ```dart
/// class MySchema extends JsonLdSchema {
///   final String name;
///   MySchema({required this.name});
///
///   @override
///   Map<String, dynamic> toMap() => {
///     '@type': 'Thing',
///     'name': name,
///   };
/// }
/// ```
abstract class JsonLdSchema {
  const JsonLdSchema();

  /// Convert this schema to a map (without `@context`).
  /// Subclasses must implement this.
  Map<String, dynamic> toMap();

  /// Convert to a complete JSON-LD string with `@context`.
  ///
  /// This is what gets injected into the document head as a
  /// `<script type="application/ld+json">` tag.
  String toJsonLd() {
    final map = <String, dynamic>{'@context': 'https://schema.org', ...toMap()};
    return const JsonEncoder.withIndent('  ').convert(map);
  }

  /// Convert to a minified JSON-LD string (no extra whitespace).
  String toJsonLdMinified() {
    final map = <String, dynamic>{'@context': 'https://schema.org', ...toMap()};
    return jsonEncode(map);
  }

  @override
  String toString() => toJsonLd();
}

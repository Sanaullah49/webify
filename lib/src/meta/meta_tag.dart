/// Represents a single HTML meta tag.
///
/// Can represent both `<meta name="..." content="...">` and
/// `<meta property="..." content="...">` tags.
///
/// ```dart
/// MetaTag(name: 'description', content: 'My page description')
/// MetaTag(property: 'og:title', content: 'My Page')
/// ```
class MetaTag {
  /// The name attribute (for standard meta tags)
  final String? name;

  /// The property attribute (for Open Graph tags)
  final String? property;

  /// The content value
  final String content;

  /// The http-equiv attribute (for HTTP header simulation)
  final String? httpEquiv;

  const MetaTag({
    this.name,
    this.property,
    required this.content,
    this.httpEquiv,
  }) : assert(
         name != null || property != null || httpEquiv != null,
         'MetaTag must have either name, property, or httpEquiv',
       );

  /// Create a name-based meta tag
  const MetaTag.name({required String this.name, required this.content})
    : property = null,
      httpEquiv = null;

  /// Create a property-based meta tag (e.g., Open Graph)
  const MetaTag.property({required String this.property, required this.content})
    : name = null,
      httpEquiv = null;

  /// Create an http-equiv meta tag
  const MetaTag.httpEquiv({
    required String this.httpEquiv,
    required this.content,
  }) : name = null,
       property = null;

  /// The key used to identify this tag (name, property, or httpEquiv)
  String get key => name ?? property ?? httpEquiv ?? '';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MetaTag &&
          runtimeType == other.runtimeType &&
          name == other.name &&
          property == other.property &&
          content == other.content &&
          httpEquiv == other.httpEquiv;

  @override
  int get hashCode =>
      name.hashCode ^ property.hashCode ^ content.hashCode ^ httpEquiv.hashCode;

  @override
  String toString() {
    if (name != null) return '<meta name="$name" content="$content">';
    if (property != null) {
      return '<meta property="$property" content="$content">';
    }
    if (httpEquiv != null) {
      return '<meta http-equiv="$httpEquiv" content="$content">';
    }
    return '<meta content="$content">';
  }
}

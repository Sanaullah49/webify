import 'package:flutter/widgets.dart';

/// Renders text with proper semantics for search engine crawlers.
///
/// On web, this ensures the text is accessible to crawlers through
/// Flutter's accessibility/semantics tree. On other platforms,
/// it renders as a normal [Text] widget.
///
/// ```dart
/// // Regular paragraph
/// SeoText('Welcome to our amazing product')
///
/// // Heading
/// SeoText.heading(
///   'Product Features',
///   style: Theme.of(context).textTheme.headlineLarge,
/// )
///
/// // Subheading
/// SeoText.subheading('Built with Flutter')
/// ```
class SeoText extends StatelessWidget {
  /// The text content
  final String text;

  /// Text style
  final TextStyle? style;

  /// Text alignment
  final TextAlign? textAlign;

  /// The semantic HTML tag this text represents
  /// (h1, h2, h3, h4, h5, h6, p, span)
  final String htmlTag;

  /// Maximum lines before truncation
  final int? maxLines;

  /// Text overflow behavior
  final TextOverflow? overflow;

  /// Text direction
  final TextDirection? textDirection;

  /// Whether this text should be treated as a heading in semantics
  final bool _isHeading;

  const SeoText(
    this.text, {
    super.key,
    this.style,
    this.textAlign,
    this.htmlTag = 'p',
    this.maxLines,
    this.overflow,
    this.textDirection,
  }) : _isHeading = false;

  /// Creates an SEO-friendly h1 heading
  const SeoText.heading(
    this.text, {
    super.key,
    this.style,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.textDirection,
  }) : htmlTag = 'h1',
       _isHeading = true;

  /// Creates an SEO-friendly h2 subheading
  const SeoText.subheading(
    this.text, {
    super.key,
    this.style,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.textDirection,
  }) : htmlTag = 'h2',
       _isHeading = true;

  /// Creates an SEO-friendly heading with custom level (1-6)
  const SeoText.headingLevel(
    this.text, {
    super.key,
    required int level,
    this.style,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.textDirection,
  }) : htmlTag = 'h${level < 1 ? 1 : (level > 6 ? 6 : level)}',
       _isHeading = true;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: text,
      header: _isHeading || htmlTag.startsWith('h'),
      child: Text(
        text,
        style: style,
        textAlign: textAlign,
        maxLines: maxLines,
        overflow: overflow,
        textDirection: textDirection,
        semanticsLabel: text,
      ),
    );
  }
}

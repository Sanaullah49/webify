import 'package:flutter/widgets.dart';

/// Image widget with SEO-friendly alt text and semantics.
///
/// Ensures images have proper accessibility labels that
/// crawlers can read through the semantics tree.
///
/// ```dart
/// SeoImage(
///   src: 'https://example.com/product.png',
///   alt: 'Blue widget product photo showing all angles',
///   width: 400,
///   height: 300,
/// )
/// ```
class SeoImage extends StatelessWidget {
  /// Image URL
  final String src;

  /// Alt text describing the image (important for SEO)
  final String alt;

  /// Image width
  final double? width;

  /// Image height
  final double? height;

  /// Box fit
  final BoxFit? fit;

  /// Alignment
  final Alignment alignment;

  /// Widget to show while image loads
  final Widget? placeholder;

  /// Widget to show if image fails to load
  final Widget? errorWidget;

  /// Image headers
  final Map<String, String>? headers;

  const SeoImage({
    super.key,
    required this.src,
    required this.alt,
    this.width,
    this.height,
    this.fit,
    this.alignment = Alignment.center,
    this.placeholder,
    this.errorWidget,
    this.headers,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: alt,
      image: true,
      child: Image.network(
        src,
        width: width,
        height: height,
        fit: fit,
        alignment: alignment,
        semanticLabel: alt,
        headers: headers,
        loadingBuilder: placeholder != null
            ? (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return SizedBox(
                  width: width,
                  height: height,
                  child: placeholder,
                );
              }
            : null,
        errorBuilder: (context, error, stackTrace) {
          return errorWidget ??
              SizedBox(
                width: width,
                height: height,
                child: const Center(
                  child: Icon(IconData(0xe3ad, fontFamily: 'MaterialIcons')),
                ),
              );
        },
      ),
    );
  }
}

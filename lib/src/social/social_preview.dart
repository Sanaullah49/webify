import '../core/webify_controller.dart';
import '../meta/og_tags.dart';
import '../meta/twitter_card.dart';

/// Manages social media preview cards for various platforms.
///
/// Configures how your page appears when shared on social media.
/// Each platform has different requirements and display formats.
///
/// ```dart
/// // Quick setup for all platforms
/// SocialPreview.apply(
///   title: 'My Amazing Product',
///   description: 'The best product ever made',
///   imageUrl: 'https://example.com/preview.png',
///   url: 'https://example.com/products/amazing',
/// );
///
/// // Platform-specific setup
/// SocialPreview.applyForPlatform(
///   platform: SocialPlatform.facebook,
///   title: 'Facebook-specific title',
///   description: 'Facebook-specific description',
///   imageUrl: 'https://example.com/fb-preview.png',
/// );
/// ```
class SocialPreview {
  const SocialPreview._();

  /// Apply social preview tags for all platforms at once.
  ///
  /// This sets Open Graph tags (Facebook, LinkedIn, Discord, Slack)
  /// and Twitter Card tags simultaneously.
  static void apply({
    required String title,
    required String description,
    required String imageUrl,
    String? url,
    String? siteName,
    String? twitterSite,
    String? twitterCreator,
    TwitterCardType twitterCardType = TwitterCardType.summaryLargeImage,
    OgType ogType = OgType.website,
    String? imageWidth,
    String? imageHeight,
    String? imageAlt,
    String? locale,
  }) {
    if (!Webify.isInitialized) return;

    final webify = Webify.instance;

    // Open Graph (Facebook, LinkedIn, Discord, Slack, etc.)
    webify.platform.setPropertyMetaTag('og:title', title);
    webify.platform.setPropertyMetaTag('og:description', description);
    webify.platform.setPropertyMetaTag('og:image', imageUrl);
    webify.platform.setPropertyMetaTag('og:type', ogType.value);

    if (url != null) {
      webify.platform.setPropertyMetaTag('og:url', url);
    }
    if (siteName != null) {
      webify.platform.setPropertyMetaTag('og:site_name', siteName);
    }
    if (imageWidth != null) {
      webify.platform.setPropertyMetaTag('og:image:width', imageWidth);
    }
    if (imageHeight != null) {
      webify.platform.setPropertyMetaTag('og:image:height', imageHeight);
    }
    if (imageAlt != null) {
      webify.platform.setPropertyMetaTag('og:image:alt', imageAlt);
    }
    if (locale != null) {
      webify.platform.setPropertyMetaTag('og:locale', locale);
    }

    // Twitter / X
    webify.platform.setMetaTag('twitter:card', twitterCardType.value);
    webify.platform.setMetaTag('twitter:title', title);
    webify.platform.setMetaTag('twitter:description', description);
    webify.platform.setMetaTag('twitter:image', imageUrl);

    if (twitterSite != null) {
      webify.platform.setMetaTag('twitter:site', twitterSite);
    } else if (webify.config.twitterSite != null) {
      webify.platform.setMetaTag('twitter:site', webify.config.twitterSite!);
    }
    if (twitterCreator != null) {
      webify.platform.setMetaTag('twitter:creator', twitterCreator);
    }
    if (imageAlt != null) {
      webify.platform.setMetaTag('twitter:image:alt', imageAlt);
    }
  }

  /// Apply social preview tags for a specific platform.
  static void applyForPlatform({
    required SocialPlatform platform,
    required String title,
    required String description,
    required String imageUrl,
    String? url,
    String? siteName,
    String? imageAlt,
  }) {
    if (!Webify.isInitialized) return;

    switch (platform) {
      case SocialPlatform.facebook:
      case SocialPlatform.linkedin:
      case SocialPlatform.discord:
      case SocialPlatform.slack:
        // All use Open Graph
        _applyOpenGraph(
          title: title,
          description: description,
          imageUrl: imageUrl,
          url: url,
          siteName: siteName,
          imageAlt: imageAlt,
        );
        break;

      case SocialPlatform.twitter:
        _applyTwitter(
          title: title,
          description: description,
          imageUrl: imageUrl,
          imageAlt: imageAlt,
        );
        break;

      case SocialPlatform.whatsapp:
      case SocialPlatform.telegram:
        // WhatsApp and Telegram read OG tags
        _applyOpenGraph(
          title: title,
          description: description,
          imageUrl: imageUrl,
          url: url,
          imageAlt: imageAlt,
        );
        break;

      case SocialPlatform.pinterest:
        _applyOpenGraph(
          title: title,
          description: description,
          imageUrl: imageUrl,
          url: url,
          imageAlt: imageAlt,
        );
        // Pinterest also reads specific pin description
        Webify.instance.platform.setMetaTag(
          'pinterest:description',
          description,
        );
        break;
    }
  }

  static void _applyOpenGraph({
    required String title,
    required String description,
    required String imageUrl,
    String? url,
    String? siteName,
    String? imageAlt,
  }) {
    final p = Webify.instance.platform;
    p.setPropertyMetaTag('og:title', title);
    p.setPropertyMetaTag('og:description', description);
    p.setPropertyMetaTag('og:image', imageUrl);
    if (url != null) p.setPropertyMetaTag('og:url', url);
    if (siteName != null) p.setPropertyMetaTag('og:site_name', siteName);
    if (imageAlt != null) p.setPropertyMetaTag('og:image:alt', imageAlt);
  }

  static void _applyTwitter({
    required String title,
    required String description,
    required String imageUrl,
    String? imageAlt,
  }) {
    final p = Webify.instance.platform;
    p.setMetaTag('twitter:card', 'summary_large_image');
    p.setMetaTag('twitter:title', title);
    p.setMetaTag('twitter:description', description);
    p.setMetaTag('twitter:image', imageUrl);
    if (imageAlt != null) p.setMetaTag('twitter:image:alt', imageAlt);
  }

  /// Get recommended image dimensions for each platform
  static SocialImageSpec recommendedImageSpec(SocialPlatform platform) {
    switch (platform) {
      case SocialPlatform.facebook:
        return const SocialImageSpec(
          width: 1200,
          height: 630,
          minWidth: 600,
          minHeight: 315,
          maxFileSize: '8MB',
          aspectRatio: '1.91:1',
          formats: ['JPG', 'PNG', 'GIF'],
        );
      case SocialPlatform.twitter:
        return const SocialImageSpec(
          width: 1200,
          height: 628,
          minWidth: 600,
          minHeight: 314,
          maxFileSize: '5MB',
          aspectRatio: '1.91:1',
          formats: ['JPG', 'PNG', 'WEBP', 'GIF'],
        );
      case SocialPlatform.linkedin:
        return const SocialImageSpec(
          width: 1200,
          height: 627,
          minWidth: 200,
          minHeight: 200,
          maxFileSize: '5MB',
          aspectRatio: '1.91:1',
          formats: ['JPG', 'PNG'],
        );
      case SocialPlatform.discord:
        return const SocialImageSpec(
          width: 1280,
          height: 720,
          minWidth: 400,
          minHeight: 300,
          maxFileSize: '8MB',
          aspectRatio: '16:9',
          formats: ['JPG', 'PNG', 'GIF'],
        );
      case SocialPlatform.pinterest:
        return const SocialImageSpec(
          width: 1000,
          height: 1500,
          minWidth: 600,
          minHeight: 900,
          maxFileSize: '10MB',
          aspectRatio: '2:3',
          formats: ['JPG', 'PNG'],
        );
      case SocialPlatform.whatsapp:
      case SocialPlatform.telegram:
      case SocialPlatform.slack:
        return const SocialImageSpec(
          width: 1200,
          height: 630,
          minWidth: 300,
          minHeight: 200,
          maxFileSize: '5MB',
          aspectRatio: '1.91:1',
          formats: ['JPG', 'PNG'],
        );
    }
  }
}

/// Supported social media platforms
enum SocialPlatform {
  facebook,
  twitter,
  linkedin,
  discord,
  pinterest,
  whatsapp,
  telegram,
  slack,
}

/// Recommended image specifications for a social platform
class SocialImageSpec {
  final int width;
  final int height;
  final int minWidth;
  final int minHeight;
  final String maxFileSize;
  final String aspectRatio;
  final List<String> formats;

  const SocialImageSpec({
    required this.width,
    required this.height,
    required this.minWidth,
    required this.minHeight,
    required this.maxFileSize,
    required this.aspectRatio,
    required this.formats,
  });

  @override
  String toString() =>
      '${width}x$height ($aspectRatio) — min: ${minWidth}x$minHeight, '
      'max: $maxFileSize, formats: ${formats.join(", ")}';
}

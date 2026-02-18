/// Open Graph protocol meta tags configuration.
///
/// These tags control how your page appears when shared on
/// Facebook, LinkedIn, Discord, Slack, and other platforms.
///
/// ```dart
/// OgTags(
///   title: 'My Product',
///   description: 'Amazing product description',
///   image: 'https://example.com/og-image.png',
///   type: OgType.product,
///   url: 'https://example.com/products/my-product',
/// )
/// ```
///
/// See: https://ogp.me/
class OgTags {
  /// og:title — The title of your page
  final String? title;

  /// og:description — A brief description
  final String? description;

  /// og:image — URL to the preview image (recommended: 1200x630)
  final String? image;

  /// og:image:width — Width of the image in pixels
  final String? imageWidth;

  /// og:image:height — Height of the image in pixels
  final String? imageHeight;

  /// og:image:alt — Alt text for the image
  final String? imageAlt;

  /// og:type — The type of content (website, article, product, etc.)
  final OgType? type;

  /// og:url — The canonical URL
  final String? url;

  /// og:site_name — The name of the overall site
  final String? siteName;

  /// og:locale — The locale (e.g., en_US)
  final String? locale;

  /// og:locale:alternate — Other available locales
  final List<String>? localeAlternate;

  /// og:video — URL to a video
  final String? video;

  /// og:audio — URL to audio
  final String? audio;

  /// og:determiner — The word before the title (a, an, the, auto, "")
  final String? determiner;

  const OgTags({
    this.title,
    this.description,
    this.image,
    this.imageWidth,
    this.imageHeight,
    this.imageAlt,
    this.type,
    this.url,
    this.siteName,
    this.locale,
    this.localeAlternate,
    this.video,
    this.audio,
    this.determiner,
  });

  /// Convert to a map of property -> content pairs
  Map<String, String> toMap() {
    final map = <String, String>{};
    if (title != null) map['og:title'] = title!;
    if (description != null) map['og:description'] = description!;
    if (image != null) map['og:image'] = image!;
    if (imageWidth != null) map['og:image:width'] = imageWidth!;
    if (imageHeight != null) map['og:image:height'] = imageHeight!;
    if (imageAlt != null) map['og:image:alt'] = imageAlt!;
    if (type != null) map['og:type'] = type!.value;
    if (url != null) map['og:url'] = url!;
    if (siteName != null) map['og:site_name'] = siteName!;
    if (locale != null) map['og:locale'] = locale!;
    if (video != null) map['og:video'] = video!;
    if (audio != null) map['og:audio'] = audio!;
    if (determiner != null) map['og:determiner'] = determiner!;
    return map;
  }
}

/// Open Graph content types
enum OgType {
  website('website'),
  article('article'),
  product('product'),
  profile('profile'),
  book('book'),
  musicSong('music.song'),
  musicAlbum('music.album'),
  musicPlaylist('music.playlist'),
  videoMovie('video.movie'),
  videoEpisode('video.episode'),
  videoTvShow('video.tv_show'),
  videoOther('video.other');

  final String value;
  const OgType(this.value);
}

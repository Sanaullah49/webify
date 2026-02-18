/// Twitter/X Card meta tags configuration.
///
/// Controls how your page appears when shared on Twitter/X.
///
/// ```dart
/// TwitterCardConfig(
///   card: TwitterCardType.summaryLargeImage,
///   title: 'My Product',
///   description: 'Amazing product description',
///   image: 'https://example.com/twitter-card.png',
///   site: '@mycompany',
///   creator: '@author',
/// )
/// ```
///
/// See: https://developer.twitter.com/en/docs/twitter-for-websites/cards
class TwitterCardConfig {
  /// The card type
  final TwitterCardType card;

  /// twitter:title — The title (max 70 chars)
  final String? title;

  /// twitter:description — The description (max 200 chars)
  final String? description;

  /// twitter:image — URL to the card image
  final String? image;

  /// twitter:image:alt — Alt text for the image
  final String? imageAlt;

  /// twitter:site — @username of the website
  final String? site;

  /// twitter:creator — @username of the content creator
  final String? creator;

  /// twitter:player — URL to the player iframe (for player cards)
  final String? player;

  /// twitter:player:width — Width of the player
  final String? playerWidth;

  /// twitter:player:height — Height of the player
  final String? playerHeight;

  const TwitterCardConfig({
    this.card = TwitterCardType.summaryLargeImage,
    this.title,
    this.description,
    this.image,
    this.imageAlt,
    this.site,
    this.creator,
    this.player,
    this.playerWidth,
    this.playerHeight,
  });

  /// Convert to a map of name -> content pairs
  Map<String, String> toMap() {
    final map = <String, String>{'twitter:card': card.value};
    if (title != null) map['twitter:title'] = title!;
    if (description != null) map['twitter:description'] = description!;
    if (image != null) map['twitter:image'] = image!;
    if (imageAlt != null) map['twitter:image:alt'] = imageAlt!;
    if (site != null) map['twitter:site'] = site!;
    if (creator != null) map['twitter:creator'] = creator!;
    if (player != null) map['twitter:player'] = player!;
    if (playerWidth != null) map['twitter:player:width'] = playerWidth!;
    if (playerHeight != null) map['twitter:player:height'] = playerHeight!;
    return map;
  }
}

/// Twitter card type variants
enum TwitterCardType {
  /// Title, description, and thumbnail image
  summary('summary'),

  /// Large prominent image with title and description
  summaryLargeImage('summary_large_image'),

  /// App install card (iOS/Android)
  app('app'),

  /// Video or audio player card
  player('player');

  final String value;
  const TwitterCardType(this.value);
}

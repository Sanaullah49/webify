import '../json_ld.dart';

/// Schema.org Article structured data.
///
/// Supports Article, NewsArticle, and BlogPosting types.
/// Helps Google show rich results for your articles.
///
/// ```dart
/// ArticleSchema(
///   headline: 'How to Use Flutter Web SEO',
///   description: 'A complete guide to SEO in Flutter Web apps',
///   datePublished: '2025-06-01',
///   author: ArticleAuthor(name: 'John Doe', url: 'https://...'),
///   publisher: ArticlePublisher(
///     name: 'My Blog',
///     logoUrl: 'https://myblog.com/logo.png',
///   ),
///   image: 'https://myblog.com/article-image.jpg',
/// )
/// ```
///
/// See: https://schema.org/Article
class ArticleSchema extends JsonLdSchema {
  final String headline;
  final String? description;
  final String? image;
  final String? datePublished;
  final String? dateModified;
  final ArticleAuthor? author;
  final ArticlePublisher? publisher;
  final List<String>? keywords;
  final String? articleBody;
  final String? articleSection;
  final int? wordCount;
  final String? url;

  /// The schema.org type: 'Article', 'NewsArticle', or 'BlogPosting'
  final ArticleType articleType;

  const ArticleSchema({
    required this.headline,
    this.description,
    this.image,
    this.datePublished,
    this.dateModified,
    this.author,
    this.publisher,
    this.keywords,
    this.articleBody,
    this.articleSection,
    this.wordCount,
    this.url,
    this.articleType = ArticleType.article,
  });

  @override
  Map<String, dynamic> toMap() {
    return {
      '@type': articleType.value,
      'headline': headline,
      if (description != null) 'description': description,
      if (image != null) 'image': image,
      if (datePublished != null) 'datePublished': datePublished,
      if (dateModified != null) 'dateModified': dateModified,
      if (author != null) 'author': author!.toMap(),
      if (publisher != null) 'publisher': publisher!.toMap(),
      if (keywords != null && keywords!.isNotEmpty)
        'keywords': keywords!.join(', '),
      if (articleBody != null) 'articleBody': articleBody,
      if (articleSection != null) 'articleSection': articleSection,
      if (wordCount != null) 'wordCount': wordCount,
      if (url != null) 'url': url,
    };
  }
}

/// Article type variants
enum ArticleType {
  article('Article'),
  newsArticle('NewsArticle'),
  blogPosting('BlogPosting'),
  techArticle('TechArticle'),
  scholarlyArticle('ScholarlyArticle');

  final String value;
  const ArticleType(this.value);
}

/// Article author information
class ArticleAuthor {
  final String name;
  final String? url;
  final String? image;

  const ArticleAuthor({required this.name, this.url, this.image});

  Map<String, dynamic> toMap() => {
    '@type': 'Person',
    'name': name,
    if (url != null) 'url': url,
    if (image != null) 'image': image,
  };
}

/// Article publisher information
class ArticlePublisher {
  final String name;
  final String? logoUrl;

  const ArticlePublisher({required this.name, this.logoUrl});

  Map<String, dynamic> toMap() => {
    '@type': 'Organization',
    'name': name,
    if (logoUrl != null) 'logo': {'@type': 'ImageObject', 'url': logoUrl},
  };
}

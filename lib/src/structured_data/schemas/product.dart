import '../json_ld.dart';

/// Schema.org Product structured data.
///
/// Enables rich product snippets in Google Search with price,
/// availability, ratings, and reviews.
///
/// ```dart
/// ProductSchema(
///   name: 'Flutter Widget Pro',
///   description: 'Premium widget collection',
///   image: 'https://example.com/product.png',
///   brand: 'My Brand',
///   sku: 'FWP-001',
///   offer: ProductOffer(price: '29.99', currency: 'USD'),
///   aggregateRating: AggregateRating(ratingValue: 4.8, reviewCount: 156),
/// )
/// ```
///
/// See: https://schema.org/Product
class ProductSchema extends JsonLdSchema {
  final String name;
  final String? description;
  final String? image;
  final List<String>? images;
  final String? brand;
  final String? sku;
  final String? gtin;
  final String? mpn;
  final String? url;
  final String? color;
  final String? material;
  final ProductOffer? offer;
  final List<ProductOffer>? offers;
  final AggregateRating? aggregateRating;
  final List<ProductReview>? reviews;
  final String? category;

  const ProductSchema({
    required this.name,
    this.description,
    this.image,
    this.images,
    this.brand,
    this.sku,
    this.gtin,
    this.mpn,
    this.url,
    this.color,
    this.material,
    this.offer,
    this.offers,
    this.aggregateRating,
    this.reviews,
    this.category,
  });

  @override
  Map<String, dynamic> toMap() {
    // Build image list
    final imageList = <String>[];
    if (image != null) imageList.add(image!);
    if (images != null) imageList.addAll(images!);

    return {
      '@type': 'Product',
      'name': name,
      if (description != null) 'description': description,
      if (imageList.length == 1) 'image': imageList.first,
      if (imageList.length > 1) 'image': imageList,
      if (brand != null) 'brand': {'@type': 'Brand', 'name': brand},
      if (sku != null) 'sku': sku,
      if (gtin != null) 'gtin': gtin,
      if (mpn != null) 'mpn': mpn,
      if (url != null) 'url': url,
      if (color != null) 'color': color,
      if (material != null) 'material': material,
      if (offer != null) 'offers': offer!.toMap(),
      if (offers != null && offers!.isNotEmpty)
        'offers': offers!.map((o) => o.toMap()).toList(),
      if (aggregateRating != null) 'aggregateRating': aggregateRating!.toMap(),
      if (reviews != null && reviews!.isNotEmpty)
        'review': reviews!.map((r) => r.toMap()).toList(),
      if (category != null) 'category': category,
    };
  }
}

/// Product offer (price, availability, etc.)
///
/// See: https://schema.org/Offer
class ProductOffer {
  final String price;
  final String currency;
  final ProductAvailability? availability;
  final String? url;
  final String? validUntil;
  final ItemCondition? itemCondition;
  final String? seller;

  const ProductOffer({
    required this.price,
    this.currency = 'USD',
    this.availability,
    this.url,
    this.validUntil,
    this.itemCondition,
    this.seller,
  });

  Map<String, dynamic> toMap() => {
    '@type': 'Offer',
    'price': price,
    'priceCurrency': currency,
    if (availability != null) 'availability': availability!.url,
    if (url != null) 'url': url,
    if (validUntil != null) 'priceValidUntil': validUntil,
    if (itemCondition != null) 'itemCondition': itemCondition!.url,
    if (seller != null) 'seller': {'@type': 'Organization', 'name': seller},
  };
}

/// Product availability options
enum ProductAvailability {
  inStock('https://schema.org/InStock'),
  outOfStock('https://schema.org/OutOfStock'),
  preOrder('https://schema.org/PreOrder'),
  discontinued('https://schema.org/Discontinued'),
  backOrder('https://schema.org/BackOrder'),
  soldOut('https://schema.org/SoldOut'),
  onlineOnly('https://schema.org/OnlineOnly'),
  limitedAvailability('https://schema.org/LimitedAvailability');

  final String url;
  const ProductAvailability(this.url);
}

/// Item condition options
enum ItemCondition {
  newCondition('https://schema.org/NewCondition'),
  used('https://schema.org/UsedCondition'),
  refurbished('https://schema.org/RefurbishedCondition'),
  damaged('https://schema.org/DamagedCondition');

  final String url;
  const ItemCondition(this.url);
}

/// Aggregate rating for a product
///
/// See: https://schema.org/AggregateRating
class AggregateRating {
  final double ratingValue;
  final int reviewCount;
  final double bestRating;
  final double worstRating;
  final int? ratingCount;

  const AggregateRating({
    required this.ratingValue,
    required this.reviewCount,
    this.bestRating = 5.0,
    this.worstRating = 1.0,
    this.ratingCount,
  });

  Map<String, dynamic> toMap() => {
    '@type': 'AggregateRating',
    'ratingValue': ratingValue,
    'reviewCount': reviewCount,
    'bestRating': bestRating,
    'worstRating': worstRating,
    if (ratingCount != null) 'ratingCount': ratingCount,
  };
}

/// Individual product review
///
/// See: https://schema.org/Review
class ProductReview {
  final String author;
  final double ratingValue;
  final String? body;
  final String? datePublished;
  final String? reviewTitle;

  const ProductReview({
    required this.author,
    required this.ratingValue,
    this.body,
    this.datePublished,
    this.reviewTitle,
  });

  Map<String, dynamic> toMap() => {
    '@type': 'Review',
    'author': {'@type': 'Person', 'name': author},
    'reviewRating': {
      '@type': 'Rating',
      'ratingValue': ratingValue,
      'bestRating': 5,
      'worstRating': 1,
    },
    if (body != null) 'reviewBody': body,
    if (datePublished != null) 'datePublished': datePublished,
    if (reviewTitle != null) 'name': reviewTitle,
  };
}

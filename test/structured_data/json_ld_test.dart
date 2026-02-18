import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:webify_toolkit/webify.dart';

void main() {
  group('OrganizationSchema', () {
    test('generates valid JSON-LD', () {
      const schema = OrganizationSchema(
        name: 'Test Company',
        url: 'https://test.com',
        logo: 'https://test.com/logo.png',
      );

      final jsonLd = schema.toJsonLd();
      final parsed = jsonDecode(jsonLd) as Map<String, dynamic>;

      expect(parsed['@context'], 'https://schema.org');
      expect(parsed['@type'], 'Organization');
      expect(parsed['name'], 'Test Company');
      expect(parsed['url'], 'https://test.com');
      expect(parsed['logo']['url'], 'https://test.com/logo.png');
    });

    test('includes sameAs when provided', () {
      const schema = OrganizationSchema(
        name: 'Test',
        sameAs: ['https://twitter.com/test', 'https://github.com/test'],
      );

      final parsed = jsonDecode(schema.toJsonLd()) as Map<String, dynamic>;
      expect(parsed['sameAs'], hasLength(2));
    });

    test('includes contact point', () {
      const schema = OrganizationSchema(
        name: 'Test',
        contactPoint: ContactPoint(
          telephone: '+1-555-0123',
          contactType: 'customer service',
        ),
      );

      final parsed = jsonDecode(schema.toJsonLd()) as Map<String, dynamic>;
      expect(parsed['contactPoint']['@type'], 'ContactPoint');
      expect(parsed['contactPoint']['telephone'], '+1-555-0123');
    });

    test('omits null fields', () {
      const schema = OrganizationSchema(name: 'Test');

      final parsed = jsonDecode(schema.toJsonLd()) as Map<String, dynamic>;
      expect(parsed.containsKey('url'), isFalse);
      expect(parsed.containsKey('logo'), isFalse);
      expect(parsed.containsKey('sameAs'), isFalse);
    });

    test('includes address', () {
      const schema = OrganizationSchema(
        name: 'Test',
        address: PostalAddress(
          streetAddress: '123 Main St',
          addressLocality: 'Springfield',
          addressRegion: 'IL',
          postalCode: '62701',
          addressCountry: 'US',
        ),
      );

      final parsed = jsonDecode(schema.toJsonLd()) as Map<String, dynamic>;
      expect(parsed['address']['@type'], 'PostalAddress');
      expect(parsed['address']['streetAddress'], '123 Main St');
    });
  });

  group('ArticleSchema', () {
    test('generates valid JSON-LD', () {
      const schema = ArticleSchema(
        headline: 'Test Article',
        description: 'A test article',
        datePublished: '2025-06-01',
        author: ArticleAuthor(name: 'John Doe'),
      );

      final parsed = jsonDecode(schema.toJsonLd()) as Map<String, dynamic>;
      expect(parsed['@type'], 'Article');
      expect(parsed['headline'], 'Test Article');
      expect(parsed['author']['@type'], 'Person');
      expect(parsed['author']['name'], 'John Doe');
    });

    test('supports different article types', () {
      const blog = ArticleSchema(
        headline: 'Blog Post',
        articleType: ArticleType.blogPosting,
      );

      final parsed = jsonDecode(blog.toJsonLd()) as Map<String, dynamic>;
      expect(parsed['@type'], 'BlogPosting');
    });

    test('includes publisher', () {
      const schema = ArticleSchema(
        headline: 'Test',
        publisher: ArticlePublisher(
          name: 'News Corp',
          logoUrl: 'https://news.com/logo.png',
        ),
      );

      final parsed = jsonDecode(schema.toJsonLd()) as Map<String, dynamic>;
      expect(parsed['publisher']['@type'], 'Organization');
      expect(parsed['publisher']['logo']['url'], 'https://news.com/logo.png');
    });
  });

  group('ProductSchema', () {
    test('generates valid JSON-LD', () {
      const schema = ProductSchema(
        name: 'Widget Pro',
        description: 'A great widget',
        brand: 'My Brand',
        sku: 'WP-001',
        offer: ProductOffer(
          price: '29.99',
          currency: 'USD',
          availability: ProductAvailability.inStock,
        ),
      );

      final parsed = jsonDecode(schema.toJsonLd()) as Map<String, dynamic>;
      expect(parsed['@type'], 'Product');
      expect(parsed['name'], 'Widget Pro');
      expect(parsed['brand']['name'], 'My Brand');
      expect(parsed['offers']['price'], '29.99');
      expect(parsed['offers']['availability'], 'https://schema.org/InStock');
    });

    test('includes aggregate rating', () {
      const schema = ProductSchema(
        name: 'Test',
        aggregateRating: AggregateRating(ratingValue: 4.5, reviewCount: 100),
      );

      final parsed = jsonDecode(schema.toJsonLd()) as Map<String, dynamic>;
      expect(parsed['aggregateRating']['ratingValue'], 4.5);
      expect(parsed['aggregateRating']['reviewCount'], 100);
    });

    test('includes reviews', () {
      const schema = ProductSchema(
        name: 'Test',
        reviews: [
          ProductReview(author: 'Jane', ratingValue: 5.0, body: 'Great!'),
        ],
      );

      final parsed = jsonDecode(schema.toJsonLd()) as Map<String, dynamic>;
      final reviews = parsed['review'] as List;
      expect(reviews, hasLength(1));
      expect(reviews[0]['author']['name'], 'Jane');
    });

    test('handles multiple images', () {
      const schema = ProductSchema(
        name: 'Test',
        image: 'https://test.com/main.jpg',
        images: ['https://test.com/side.jpg', 'https://test.com/back.jpg'],
      );

      final parsed = jsonDecode(schema.toJsonLd()) as Map<String, dynamic>;
      expect(parsed['image'], hasLength(3));
    });
  });

  group('BreadcrumbSchema', () {
    test('generates correct positions', () {
      const schema = BreadcrumbSchema(
        items: [
          BreadcrumbItem(name: 'Home', url: 'https://test.com'),
          BreadcrumbItem(name: 'Products', url: 'https://test.com/products'),
          BreadcrumbItem(name: 'Widget'),
        ],
      );

      final parsed = jsonDecode(schema.toJsonLd()) as Map<String, dynamic>;
      final items = parsed['itemListElement'] as List;

      expect(items[0]['position'], 1);
      expect(items[0]['name'], 'Home');
      expect(items[1]['position'], 2);
      expect(items[2]['position'], 3);
      expect(items[2].containsKey('item'), isFalse);
    });
  });

  group('FaqSchema', () {
    test('generates valid FAQ JSON-LD', () {
      const schema = FaqSchema(
        questions: [
          FaqItem(question: 'What is this?', answer: 'A test.'),
          FaqItem(question: 'How does it work?', answer: 'Very well.'),
        ],
      );

      final parsed = jsonDecode(schema.toJsonLd()) as Map<String, dynamic>;
      expect(parsed['@type'], 'FAQPage');
      final questions = parsed['mainEntity'] as List;
      expect(questions, hasLength(2));
      expect(questions[0]['@type'], 'Question');
      expect(questions[0]['acceptedAnswer']['@type'], 'Answer');
    });
  });

  group('WebsiteSchema', () {
    test('generates sitelinks search box', () {
      const schema = WebsiteSchema(
        name: 'Test Site',
        url: 'https://test.com',
        enableSiteSearch: true,
        searchUrlTemplate: 'https://test.com/search?q={search_term_string}',
      );

      final parsed = jsonDecode(schema.toJsonLd()) as Map<String, dynamic>;
      expect(parsed['potentialAction']['@type'], 'SearchAction');
    });

    test('omits search when not enabled', () {
      const schema = WebsiteSchema(name: 'Test', url: 'https://test.com');

      final parsed = jsonDecode(schema.toJsonLd()) as Map<String, dynamic>;
      expect(parsed.containsKey('potentialAction'), isFalse);
    });
  });

  group('PersonSchema', () {
    test('generates valid JSON-LD', () {
      const schema = PersonSchema(
        name: 'John Doe',
        jobTitle: 'Developer',
        worksFor: 'Test Corp',
        sameAs: ['https://github.com/john'],
      );

      final parsed = jsonDecode(schema.toJsonLd()) as Map<String, dynamic>;
      expect(parsed['@type'], 'Person');
      expect(parsed['worksFor']['@type'], 'Organization');
    });
  });

  group('EventSchema', () {
    test('generates valid JSON-LD', () {
      const schema = EventSchema(
        name: 'FlutterCon',
        startDate: '2025-07-15T09:00:00+02:00',
        endDate: '2025-07-17T18:00:00+02:00',
        eventStatus: EventStatus.scheduled,
        eventAttendanceMode: EventAttendanceMode.offline,
        location: EventLocation(
          name: 'Convention Center',
          address: PostalAddress(
            addressLocality: 'Berlin',
            addressCountry: 'DE',
          ),
        ),
      );

      final parsed = jsonDecode(schema.toJsonLd()) as Map<String, dynamic>;
      expect(parsed['@type'], 'Event');
      expect(parsed['location']['@type'], 'Place');
      expect(parsed['eventStatus'], 'https://schema.org/EventScheduled');
    });

    test('virtual event uses VirtualLocation', () {
      const schema = EventSchema(
        name: 'Webinar',
        startDate: '2025-08-01T14:00:00Z',
        location: EventLocation(
          name: 'Zoom',
          url: 'https://zoom.us/meeting/123',
        ),
      );

      final parsed = jsonDecode(schema.toJsonLd()) as Map<String, dynamic>;
      expect(parsed['location']['@type'], 'VirtualLocation');
    });
  });

  group('LocalBusinessSchema', () {
    test('generates valid JSON-LD', () {
      const schema = LocalBusinessSchema(
        name: 'My Restaurant',
        businessType: LocalBusinessType.restaurant,
        telephone: '+1-555-0123',
        address: PostalAddress(
          streetAddress: '123 Main St',
          addressLocality: 'Springfield',
        ),
        geo: GeoCoordinates(latitude: 39.78, longitude: -89.65),
        priceRange: '\$\$',
      );

      final parsed = jsonDecode(schema.toJsonLd()) as Map<String, dynamic>;
      expect(parsed['@type'], 'Restaurant');
      expect(parsed['geo']['latitude'], 39.78);
      expect(parsed['priceRange'], '\$\$');
    });

    test('includes opening hours', () {
      const schema = LocalBusinessSchema(
        name: 'Shop',
        openingHours: [
          OpeningHours(dayOfWeek: 'Monday', opens: '09:00', closes: '17:00'),
          OpeningHours(dayOfWeek: 'Tuesday', opens: '09:00', closes: '17:00'),
        ],
      );

      final parsed = jsonDecode(schema.toJsonLd()) as Map<String, dynamic>;
      final hours = parsed['openingHoursSpecification'] as List;
      expect(hours, hasLength(2));
      expect(hours[0]['dayOfWeek'], 'https://schema.org/Monday');
    });
  });

  group('CustomSchema', () {
    test('passes through raw data', () {
      const schema = CustomSchema(
        data: {
          '@type': 'SoftwareApplication',
          'name': 'My App',
          'operatingSystem': 'Web',
        },
      );

      final parsed = jsonDecode(schema.toJsonLd()) as Map<String, dynamic>;
      expect(parsed['@type'], 'SoftwareApplication');
      expect(parsed['operatingSystem'], 'Web');
    });
  });

  group('SchemaGraph', () {
    test('combines multiple schemas', () {
      const graph = SchemaGraph(
        schemas: [
          OrganizationSchema(name: 'Test Co'),
          WebsiteSchema(name: 'Test', url: 'https://test.com'),
        ],
      );

      final parsed = jsonDecode(graph.toJsonLd()) as Map<String, dynamic>;
      final graphItems = parsed['@graph'] as List;
      expect(graphItems, hasLength(2));
      expect(graphItems[0]['@type'], 'Organization');
      expect(graphItems[1]['@type'], 'WebSite');
    });
  });

  group('toJsonLdMinified', () {
    test('produces compact output', () {
      const schema = OrganizationSchema(name: 'Test');
      final minified = schema.toJsonLdMinified();

      expect(minified.contains('\n'), isFalse);
      expect(minified.contains('  '), isFalse);
    });
  });
}

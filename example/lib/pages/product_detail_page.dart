import 'package:flutter/material.dart';
import 'package:webify_toolkit/webify.dart';

class ProductDetailPage extends StatelessWidget {
  const ProductDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SeoPage(
      title: 'Flutter Widget Pro',
      description:
          'Premium Flutter widget collection with 500+ production-ready '
          'components. Build beautiful apps faster. Starting at \$29.99.',
      canonicalUrl: 'https://webify-example.com/products/flutter-widget-pro',
      ogImage: 'https://webify-example.com/products/widget-pro-og.png',
      keywords: const ['flutter', 'widgets', 'ui kit', 'components'],
      structuredData: [
        const ProductSchema(
          name: 'Flutter Widget Pro',
          description:
              'Premium Flutter widget collection with 500+ production-ready '
              'components. Build beautiful apps faster.',
          image: 'https://webify-example.com/products/widget-pro.png',
          brand: 'Webify Example Co.',
          sku: 'FWP-001',
          offer: ProductOffer(
            price: '29.99',
            currency: 'USD',
            availability: ProductAvailability.inStock,
            url: 'https://webify-example.com/products/flutter-widget-pro',
          ),
          aggregateRating: AggregateRating(ratingValue: 4.8, reviewCount: 156),
          reviews: [
            ProductReview(
              author: 'Jane Smith',
              ratingValue: 5.0,
              body: 'The best widget collection for Flutter! Saved me weeks.',
              datePublished: '2025-05-20',
            ),
            ProductReview(
              author: 'John Doe',
              ratingValue: 4.5,
              body: 'Great variety and well-documented components.',
              datePublished: '2025-05-15',
            ),
          ],
        ),
        const BreadcrumbSchema(
          items: [
            BreadcrumbItem(name: 'Home', url: 'https://webify-example.com'),
            BreadcrumbItem(
              name: 'Products',
              url: 'https://webify-example.com/products',
            ),
            BreadcrumbItem(name: 'Flutter Widget Pro'),
          ],
        ),
        const FaqSchema(
          questions: [
            FaqItem(
              question: 'What is Flutter Widget Pro?',
              answer:
                  'Flutter Widget Pro is a premium collection of 500+ '
                  'production-ready Flutter widgets and components '
                  'for building beautiful apps faster.',
            ),
            FaqItem(
              question: 'Does it work with Flutter Web?',
              answer:
                  'Yes! All widgets are fully compatible with Flutter Web, '
                  'iOS, Android, macOS, Linux, and Windows.',
            ),
            FaqItem(
              question: 'Is there a free trial?',
              answer:
                  'We offer a free starter pack with 50 widgets. '
                  'Upgrade to Pro for the full 500+ collection.',
            ),
          ],
        ),
      ],
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Flutter Widget Pro'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 800),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Product image
                  SeoImage(
                    src:
                        'https://via.placeholder.com/800x400/4285F4/FFFFFF?text=Flutter+Widget+Pro',
                    alt:
                        'Flutter Widget Pro — Premium widget collection preview',
                    width: double.infinity,
                    height: 300,
                    fit: BoxFit.cover,
                  ),
                  const SizedBox(height: 24),

                  SeoText.heading(
                    'Flutter Widget Pro',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),

                  // Rating
                  Row(
                    children: [
                      ...List.generate(5, (i) {
                        return Icon(
                          i < 4 ? Icons.star : Icons.star_half,
                          color: Colors.amber,
                          size: 20,
                        );
                      }),
                      const SizedBox(width: 8),
                      Text(
                        '4.8 (156 reviews)',
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  const SeoText(
                    'Premium Flutter widget collection with 500+ '
                    'production-ready components. Build beautiful, '
                    'responsive apps faster than ever before.',
                  ),
                  const SizedBox(height: 24),

                  // Price
                  const Text(
                    '\$29.99',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                  const SizedBox(height: 16),

                  FilledButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.shopping_cart),
                    label: const Text('Add to Cart'),
                  ),
                  const SizedBox(height: 48),

                  // FAQ Section
                  SeoText.subheading(
                    'Frequently Asked Questions',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 16),

                  const _FaqItem(
                    question: 'What is Flutter Widget Pro?',
                    answer:
                        'Flutter Widget Pro is a premium collection of 500+ '
                        'production-ready Flutter widgets and components.',
                  ),
                  const _FaqItem(
                    question: 'Does it work with Flutter Web?',
                    answer:
                        'Yes! All widgets are fully compatible with Flutter Web, '
                        'iOS, Android, macOS, Linux, and Windows.',
                  ),
                  const _FaqItem(
                    question: 'Is there a free trial?',
                    answer:
                        'We offer a free starter pack with 50 widgets. '
                        'Upgrade to Pro for the full 500+ collection.',
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _FaqItem extends StatefulWidget {
  final String question;
  final String answer;

  const _FaqItem({required this.question, required this.answer});

  @override
  State<_FaqItem> createState() => _FaqItemState();
}

class _FaqItemState extends State<_FaqItem> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: InkWell(
        onTap: () => setState(() => _expanded = !_expanded),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      widget.question,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  Icon(_expanded ? Icons.expand_less : Icons.expand_more),
                ],
              ),
              if (_expanded) ...[
                const SizedBox(height: 8),
                Text(widget.answer),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:webify_toolkit/webify.dart';

class ProductPage extends StatelessWidget {
  const ProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SeoPage(
      title: 'Products',
      description:
          'Browse our collection of Flutter development tools and widgets.',
      canonicalUrl: 'https://webify-example.com/products',
      ogImage: 'https://webify-example.com/og-products.png',
      structuredData: [
        const BreadcrumbSchema(
          items: [
            BreadcrumbItem(name: 'Home', url: 'https://webify-example.com'),
            BreadcrumbItem(name: 'Products'),
          ],
        ),
      ],
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Products'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        body: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: ListView(
              padding: const EdgeInsets.all(24),
              children: [
                SeoText.heading(
                  'Our Products',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 24),
                SeoLink(
                  href: '/products/flutter-widget-pro',
                  anchor: 'Flutter Widget Pro — Premium widget collection',
                  onTap: () => Navigator.pushNamed(
                    context,
                    '/products/flutter-widget-pro',
                  ),
                  child: Card(
                    clipBehavior: Clip.antiAlias,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          height: 200,
                          width: double.infinity,
                          color: Colors.blue.shade50,
                          child: const Center(
                            child: Icon(
                              Icons.widgets,
                              size: 64,
                              color: Colors.blue,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Flutter Widget Pro',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Premium collection of 500+ production-ready '
                                'Flutter widgets and components.',
                                style: TextStyle(color: Colors.grey[600]),
                              ),
                              const SizedBox(height: 8),
                              const Text(
                                '\$29.99',
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.green,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

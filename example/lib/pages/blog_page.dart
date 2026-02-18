import 'package:flutter/material.dart';
import 'package:webify_toolkit/webify.dart';

class BlogPage extends StatelessWidget {
  const BlogPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SeoPage(
      title: 'Blog',
      description: 'Articles about Flutter Web development, SEO, and more.',
      canonicalUrl: 'https://webify-example.com/blog',
      structuredData: [
        const BreadcrumbSchema(
          items: [
            BreadcrumbItem(name: 'Home', url: 'https://webify-example.com'),
            BreadcrumbItem(name: 'Blog'),
          ],
        ),
      ],
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Blog'),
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
                  'Blog',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 24),
                _buildArticleCard(
                  context,
                  title: 'Flutter Web SEO: The Complete Guide',
                  excerpt:
                      'Everything you need to know about making your '
                      'Flutter Web app visible to search engines.',
                  date: 'June 1, 2025',
                  author: 'Sana Ullah',
                ),
                _buildArticleCard(
                  context,
                  title: 'Structured Data for Flutter Web',
                  excerpt:
                      'How to implement JSON-LD structured data in your '
                      'Flutter Web application using webify.',
                  date: 'May 25, 2025',
                  author: 'Sana Ullah',
                ),
                _buildArticleCard(
                  context,
                  title: 'Social Media Previews with Flutter',
                  excerpt:
                      'Configure Open Graph and Twitter Card meta tags '
                      'for beautiful social media previews.',
                  date: 'May 18, 2025',
                  author: 'Sana Ullah',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildArticleCard(
    BuildContext context, {
    required String title,
    required String excerpt,
    required String date,
    required String author,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: InkWell(
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Article: $title (demo — no detail page)'),
              duration: const Duration(seconds: 2),
            ),
          );
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(excerpt, style: TextStyle(color: Colors.grey[600])),
              const SizedBox(height: 12),
              Row(
                children: [
                  Icon(Icons.person, size: 14, color: Colors.grey[500]),
                  const SizedBox(width: 4),
                  Text(
                    author,
                    style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                  ),
                  const SizedBox(width: 16),
                  Icon(Icons.calendar_today, size: 14, color: Colors.grey[500]),
                  const SizedBox(width: 4),
                  Text(
                    date,
                    style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                  ),
                  const Spacer(),
                  Text(
                    'Read →',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.blue[600],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

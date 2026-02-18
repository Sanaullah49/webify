import 'package:flutter/material.dart';
import 'package:webify_toolkit/webify.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SeoPage(
      title: 'About Us',
      description:
          'Learn about Webify Example Co. and our mission to make '
          'Flutter Web SEO accessible to everyone.',
      canonicalUrl: 'https://webify-example.com/about',
      ogImage: 'https://webify-example.com/og-about.png',
      structuredData: [
        const OrganizationSchema(
          name: 'Webify Example Co.',
          url: 'https://webify-example.com',
          logo: 'https://webify-example.com/logo.png',
          description: 'Making Flutter Web SEO accessible to every developer.',
          email: 'hello@webify-example.com',
          foundingDate: '2025',
          sameAs: [
            'https://twitter.com/webify_flutter',
            'https://github.com/thesanaullah/webify',
          ],
          address: PostalAddress(
            addressLocality: 'San Francisco',
            addressRegion: 'CA',
            addressCountry: 'US',
          ),
        ),
        const BreadcrumbSchema(
          items: [
            BreadcrumbItem(name: 'Home', url: 'https://webify-example.com'),
            BreadcrumbItem(name: 'About'),
          ],
        ),
        const PersonSchema(
          name: 'Sana Ullah',
          jobTitle: 'Flutter Developer',
          url: 'https://thesanaullah.dev',
          sameAs: [
            'https://github.com/thesanaullah',
            'https://pub.dev/publishers/thesanaullah.dev',
          ],
        ),
      ],
      child: Scaffold(
        appBar: AppBar(
          title: const Text('About'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        body: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SeoText.heading(
                    'About Webify Example',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const SeoText(
                    'Webify Example Co. is dedicated to making Flutter Web SEO '
                    'accessible to every developer. We believe that Flutter Web '
                    'apps should be just as discoverable as traditional web apps.',
                  ),
                  const SizedBox(height: 24),
                  SeoText.subheading(
                    'Our Mission',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 12),
                  const SeoText(
                    'Flutter Web renders to Canvas, making content invisible to '
                    'search engines. Our mission is to bridge this gap with tools '
                    'that inject proper meta tags, structured data, and semantic '
                    'information that crawlers can read.',
                  ),
                  const SizedBox(height: 32),

                  // Inspect head button
                  Card(
                    color: Colors.green.shade50,
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(
                                Icons.code,
                                color: Colors.green,
                                size: 28,
                              ),
                              const SizedBox(width: 12),
                              Text(
                                'See webify in action',
                                style: Theme.of(context).textTheme.titleMedium
                                    ?.copyWith(fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            '1. Right-click → Inspect (or F12)\n'
                            '2. Go to Elements tab\n'
                            '3. Look at <head> — you\'ll see:\n'
                            '   • <title>About Us | Webify Example</title>\n'
                            '   • <meta property="og:title" ...>\n'
                            '   • <meta name="description" ...>\n'
                            '   • <script type="application/ld+json"> with Organization, Breadcrumb, Person schemas\n'
                            '   • <link rel="canonical" ...>',
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Links
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Links',
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 12),
                          _linkTile(
                            icon: Icons.public,
                            title: 'pub.dev/packages/webify_toolkit',
                            subtitle: 'View package on pub.dev',
                            onTap: () => _showLinkSnackbar(
                              context,
                              'https://pub.dev/packages/webify_toolkit',
                            ),
                          ),
                          _linkTile(
                            icon: Icons.code,
                            title: 'github.com/thesanaullah/webify',
                            subtitle: 'View source code',
                            onTap: () => _showLinkSnackbar(
                              context,
                              'https://github.com/thesanaullah/webify',
                            ),
                          ),
                          _linkTile(
                            icon: Icons.coffee,
                            title: 'Buy me a coffee',
                            subtitle: 'buymeacoffee.com/sanaullah49',
                            onTap: () => _showLinkSnackbar(
                              context,
                              'https://buymeacoffee.com/sanaullah49',
                            ),
                          ),
                          _linkTile(
                            icon: Icons.person,
                            title:
                                'https://pub.dev/publishers/thesanaullah.dev/packages',
                            subtitle: 'More packages by the author',
                            onTap: () => _showLinkSnackbar(
                              context,
                              'https://pub.dev/publishers/thesanaullah.dev/packages',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _linkTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: Colors.blue),
      title: Text(title, style: const TextStyle(fontSize: 14)),
      subtitle: Text(subtitle, style: const TextStyle(fontSize: 12)),
      trailing: const Icon(Icons.open_in_new, size: 16),
      onTap: onTap,
      contentPadding: EdgeInsets.zero,
    );
  }

  void _showLinkSnackbar(BuildContext context, String url) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Would open: $url'),
        duration: const Duration(seconds: 2),
        action: SnackBarAction(label: 'OK', onPressed: () {}),
      ),
    );
  }
}

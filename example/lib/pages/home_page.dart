import 'package:flutter/material.dart';
import 'package:webify_toolkit/webify.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SeoPage(
      title: 'Home',
      description:
          'Webify Example — Build SEO-friendly Flutter Web applications '
          'with meta tags, structured data, and social previews.',
      canonicalUrl: 'https://webify-example.com/',
      ogImage: 'https://webify-example.com/og-home.png',
      keywords: const ['flutter', 'seo', 'web', 'webify'],
      structuredData: [
        const WebsiteSchema(
          name: 'Webify Example',
          url: 'https://webify-example.com',
          description: 'Demo Flutter Web SEO app built with webify',
          enableSiteSearch: true,
          searchUrlTemplate:
              'https://webify-example.com/search?q={search_term_string}',
        ),
      ],
      noscriptLinks: const [
        NoscriptLink(href: '/products', text: 'Products'),
        NoscriptLink(href: '/blog', text: 'Blog'),
        NoscriptLink(href: '/about', text: 'About'),
      ],
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Webify Example'),
          actions: [
            TextButton.icon(
              onPressed: () {
                // Show social debug dialog
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  builder: (context) => DraggableScrollableSheet(
                    initialChildSize: 0.7,
                    minChildSize: 0.3,
                    maxChildSize: 0.95,
                    expand: false,
                    builder: (context, controller) => const Padding(
                      padding: EdgeInsets.all(16),
                      child: SocialDebugPanel(),
                    ),
                  ),
                );
              },
              icon: const Icon(Icons.bug_report, size: 18),
              label: const Text('SEO Debug'),
            ),
          ],
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 800),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 40),
                  SeoText.heading(
                    'Welcome to Webify',
                    style: Theme.of(context).textTheme.displaySmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  SeoText(
                    'Make your Flutter Web app visible to search engines. '
                    'Meta tags, structured data, social previews, and more.',
                    style: Theme.of(
                      context,
                    ).textTheme.bodyLarge?.copyWith(color: Colors.grey[600]),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 48),

                  // Navigation buttons
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton.icon(
                        onPressed: () =>
                            Navigator.pushNamed(context, '/products'),
                        icon: const Icon(Icons.widgets),
                        label: const Text('Products'),
                      ),
                      const SizedBox(width: 16),
                      ElevatedButton.icon(
                        onPressed: () => Navigator.pushNamed(context, '/blog'),
                        icon: const Icon(Icons.article),
                        label: const Text('Blog'),
                      ),
                      const SizedBox(width: 16),
                      ElevatedButton.icon(
                        onPressed: () => Navigator.pushNamed(context, '/about'),
                        icon: const Icon(Icons.info),
                        label: const Text('About'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 64),

                  SeoText.subheading(
                    'Features',
                    style: Theme.of(context).textTheme.headlineMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),

                  // Feature cards
                  _buildFeatureCard(
                    context,
                    icon: Icons.label,
                    title: 'Meta Tags',
                    description:
                        'Title, description, Open Graph, Twitter Cards — '
                        'all managed declaratively with SeoPage widget.',
                    route: '/products',
                    routeLabel: 'See it in Products page →',
                  ),
                  _buildFeatureCard(
                    context,
                    icon: Icons.code,
                    title: 'Structured Data (JSON-LD)',
                    description:
                        '10+ Schema.org types — Product, Article, FAQ, '
                        'Breadcrumb, Organization, Event, and more.',
                    route: '/products/flutter-widget-pro',
                    routeLabel: 'See it in Product Detail →',
                  ),
                  _buildFeatureCard(
                    context,
                    icon: Icons.map,
                    title: 'Sitemap & Robots',
                    description:
                        'Generate sitemap.xml and robots.txt with the CLI tool. '
                        'Run: dart run tool/webify_generate.dart',
                  ),
                  _buildFeatureCard(
                    context,
                    icon: Icons.analytics,
                    title: 'Analytics',
                    description:
                        'GA4, GTM, Plausible, or custom analytics. '
                        'Check the console to see page view tracking.',
                  ),
                  _buildFeatureCard(
                    context,
                    icon: Icons.share,
                    title: 'Social Previews',
                    description:
                        'See how your pages look when shared on Facebook, '
                        'Twitter, LinkedIn, and more.',
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        builder: (context) => DraggableScrollableSheet(
                          initialChildSize: 0.7,
                          minChildSize: 0.3,
                          maxChildSize: 0.95,
                          expand: false,
                          builder: (context, controller) => const Padding(
                            padding: EdgeInsets.all(16),
                            child: SocialDebugPanel(),
                          ),
                        ),
                      );
                    },
                    routeLabel: 'Open Social Preview Debug →',
                  ),
                  _buildFeatureCard(
                    context,
                    icon: Icons.bug_report,
                    title: 'Debug Tools',
                    description:
                        'SEO audit, schema validation, and debug overlay. '
                        'Tap the "SEO Debug" button in the app bar.',
                  ),

                  const SizedBox(height: 40),

                  // SEO Audit section
                  Card(
                    color: Colors.blue.shade50,
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          const Icon(
                            Icons.search,
                            size: 40,
                            color: Colors.blue,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'Run SEO Audit',
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Open browser DevTools → Elements tab → '
                            'inspect <head> to see all meta tags and '
                            'JSON-LD injected by webify.',
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton(
                            onPressed: () {
                              final results = SeoValidator.audit();
                              showDialog(
                                context: context,
                                builder: (context) => AlertDialog(
                                  title: const Text('SEO Audit Results'),
                                  content: SizedBox(
                                    width: 400,
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: results.isEmpty
                                          ? [
                                              const Row(
                                                children: [
                                                  Icon(
                                                    Icons.check_circle,
                                                    color: Colors.green,
                                                  ),
                                                  SizedBox(width: 8),
                                                  Text('All checks passed!'),
                                                ],
                                              ),
                                            ]
                                          : results
                                                .map(
                                                  (r) => Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                          bottom: 8,
                                                        ),
                                                    child: Row(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Icon(
                                                          r.severity ==
                                                                  AuditSeverity
                                                                      .error
                                                              ? Icons.error
                                                              : r.severity ==
                                                                    AuditSeverity
                                                                        .warning
                                                              ? Icons.warning
                                                              : Icons.info,
                                                          color:
                                                              r.severity ==
                                                                  AuditSeverity
                                                                      .error
                                                              ? Colors.red
                                                              : r.severity ==
                                                                    AuditSeverity
                                                                        .warning
                                                              ? Colors.orange
                                                              : Colors.blue,
                                                          size: 18,
                                                        ),
                                                        const SizedBox(
                                                          width: 8,
                                                        ),
                                                        Expanded(
                                                          child: Text(
                                                            r.message,
                                                            style:
                                                                const TextStyle(
                                                                  fontSize: 13,
                                                                ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                )
                                                .toList(),
                                    ),
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () => Navigator.pop(context),
                                      child: const Text('Close'),
                                    ),
                                  ],
                                ),
                              );
                            },
                            child: const Text('Run Audit'),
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

  Widget _buildFeatureCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String description,
    String? route,
    String? routeLabel,
    VoidCallback? onTap,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap:
            onTap ??
            (route != null ? () => Navigator.pushNamed(context, route) : null),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, size: 32, color: Colors.blue),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                    ),
                    if (routeLabel != null) ...[
                      const SizedBox(height: 8),
                      Text(
                        routeLabel,
                        style: const TextStyle(
                          fontSize: 13,
                          color: Colors.blue,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              if (route != null || onTap != null)
                const Icon(Icons.chevron_right, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }
}

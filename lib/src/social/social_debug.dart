import 'package:flutter/material.dart';

import '../core/webify_controller.dart';
import 'social_preview.dart';

/// A debug widget that shows how your page will look when shared
/// on various social media platforms.
///
/// Use this during development to verify your social preview cards.
///
/// ```dart
/// // Show as a dialog
/// SocialDebugDialog.show(context);
///
/// // Or use the widget directly
/// SocialDebugPanel()
/// ```
class SocialDebugPanel extends StatelessWidget {
  const SocialDebugPanel({super.key});

  @override
  Widget build(BuildContext context) {
    if (!Webify.isInitialized) {
      return const Center(child: Text('Webify not initialized'));
    }

    final meta = Webify.instance.currentMeta;
    final title = Webify.instance.currentTitle ?? 'No title set';

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Social Preview Debug',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),

          // Facebook / OG Preview
          _buildPreviewCard(
            platform: 'Facebook / LinkedIn / Discord',
            title: meta['og:title'] ?? title,
            description: meta['og:description'] ?? meta['description'] ?? '',
            image: meta['og:image'],
            url: meta['og:url'] ?? '',
            siteName: meta['og:site_name'],
            color: const Color(0xFF1877F2),
          ),

          const SizedBox(height: 16),

          // Twitter Preview
          _buildPreviewCard(
            platform: 'Twitter / X',
            title: meta['twitter:title'] ?? meta['og:title'] ?? title,
            description:
                meta['twitter:description'] ??
                meta['og:description'] ??
                meta['description'] ??
                '',
            image: meta['twitter:image'] ?? meta['og:image'],
            url: meta['og:url'] ?? '',
            cardType: meta['twitter:card'] ?? 'summary_large_image',
            color: const Color(0xFF1DA1F2),
          ),

          const SizedBox(height: 16),

          // Raw Meta Tags
          _buildMetaTable(meta, title),

          const SizedBox(height: 16),

          // Image Spec Recommendations
          _buildImageRecommendations(),
        ],
      ),
    );
  }

  Widget _buildPreviewCard({
    required String platform,
    required String title,
    required String description,
    String? image,
    required String url,
    String? siteName,
    String? cardType,
    required Color color,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(4),
          ),
          child: Text(
            platform,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(8),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Image preview
              Container(
                width: double.infinity,
                height: 150,
                color: Colors.grey.shade200,
                child: image != null
                    ? Image.network(
                        image,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(
                                Icons.broken_image,
                                color: Colors.grey,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Failed to load:\n$image',
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 10,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    : const Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.image_not_supported,
                              color: Colors.grey,
                              size: 32,
                            ),
                            SizedBox(height: 4),
                            Text(
                              'No image set',
                              style: TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      ),
              ),

              // Text content
              Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (siteName != null)
                      Text(
                        siteName,
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade600,
                      ),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (url.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(
                          url,
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.grey.shade500,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMetaTable(Map<String, String> meta, String title) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Current Meta Tags',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            borderRadius: BorderRadius.circular(8),
          ),
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _metaRow('title', title),
              ...meta.entries.map((e) => _metaRow(e.key, e.value)),
              if (meta.isEmpty)
                const Text(
                  'No meta tags set',
                  style: TextStyle(
                    fontStyle: FontStyle.italic,
                    color: Colors.grey,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _metaRow(String name, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 140,
            child: Text(
              name,
              style: const TextStyle(
                fontFamily: 'monospace',
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: Colors.indigo,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontFamily: 'monospace', fontSize: 11),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImageRecommendations() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Recommended Image Sizes',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        ...SocialPlatform.values.map((p) {
          final spec = SocialPreview.recommendedImageSpec(p);
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 2),
            child: Text(
              '${p.name}: $spec',
              style: const TextStyle(fontSize: 11, fontFamily: 'monospace'),
            ),
          );
        }),
      ],
    );
  }
}

/// Shows the social debug panel as a bottom sheet dialog.
class SocialDebugDialog {
  const SocialDebugDialog._();

  /// Show the social preview debug panel as a modal bottom sheet.
  static void show(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (sheetContext) => DraggableScrollableSheet(
        initialChildSize: 0.7,
        minChildSize: 0.3,
        maxChildSize: 0.95,
        expand: false,
        builder: (dragContext, controller) => Column(
          children: [
            Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const Expanded(child: SocialDebugPanel()),
          ],
        ),
      ),
    );
  }
}

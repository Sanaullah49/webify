import '../core/webify_controller.dart';

/// Manages <noscript> fallback content for search engine crawlers.
///
/// When search engine crawlers can't execute JavaScript (or choose not to),
/// they see the content inside <noscript> tags. This provides a semantic
/// HTML representation of your Flutter app's content.
///
/// ```dart
/// NoscriptFallback.inject(
///   title: 'My Product',
///   description: 'Amazing product description',
///   links: [
///     NoscriptLink(href: '/', text: 'Home'),
///     NoscriptLink(href: '/products', text: 'Products'),
///     NoscriptLink(href: '/about', text: 'About'),
///   ],
///   content: '<p>Additional content visible to non-JS crawlers</p>',
/// );
/// ```
class NoscriptFallback {
  const NoscriptFallback._();

  /// Inject noscript fallback content
  static void inject({
    required String title,
    String? description,
    List<NoscriptLink>? links,
    String? content,
    List<NoscriptHeading>? headings,
    List<String>? paragraphs,
  }) {
    if (!Webify.isInitialized) return;

    final buffer = StringBuffer();

    // Main heading
    buffer.writeln('<h1>${_escape(title)}</h1>');

    // Description
    if (description != null) {
      buffer.writeln('<p>${_escape(description)}</p>');
    }

    // Additional headings
    if (headings != null) {
      for (final heading in headings) {
        final tag = 'h${heading.level.clamp(1, 6)}';
        buffer.writeln('<$tag>${_escape(heading.text)}</$tag>');
      }
    }

    // Paragraphs
    if (paragraphs != null) {
      for (final p in paragraphs) {
        buffer.writeln('<p>${_escape(p)}</p>');
      }
    }

    // Navigation links
    if (links != null && links.isNotEmpty) {
      buffer.writeln('<nav>');
      buffer.writeln('  <ul>');
      for (final link in links) {
        final ariaLabel = link.ariaLabel != null
            ? ' aria-label="${_escape(link.ariaLabel!)}"'
            : '';
        final rel = link.rel != null ? ' rel="${_escape(link.rel!)}"' : '';
        buffer.writeln(
          '    <li><a href="${_escape(link.href)}"$ariaLabel$rel>'
          '${_escape(link.text)}</a></li>',
        );
      }
      buffer.writeln('  </ul>');
      buffer.writeln('</nav>');
    }

    // Raw content
    if (content != null) {
      buffer.writeln(content);
    }

    Webify.instance.platform.injectNoscriptContent(buffer.toString());
  }

  /// Remove any injected noscript content
  static void remove() {
    if (!Webify.isInitialized) return;
    Webify.instance.platform.injectNoscriptContent('');
  }

  static String _escape(String input) {
    return input
        .replaceAll('&', '&amp;')
        .replaceAll('<', '&lt;')
        .replaceAll('>', '&gt;')
        .replaceAll('"', '&quot;')
        .replaceAll("'", '&#x27;');
  }
}

/// A heading entry for noscript content
class NoscriptHeading {
  final String text;
  final int level; // 1–6

  const NoscriptHeading({required this.text, this.level = 2});
}

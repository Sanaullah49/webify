/// Flutter Web SEO Toolkit
///
/// Make your Flutter Web app visible to search engines with
/// meta tags, structured data (JSON-LD), sitemap generation,
/// social preview cards, and analytics integration.
///
/// ## Quick Start
///
/// ```dart
/// void main() {
///   WidgetsFlutterBinding.ensureInitialized();
///   Webify.initialize(
///     config: WebifyConfig(
///       baseUrl: 'https://myapp.com',
///       defaultTitle: 'My App',
///       titleTemplate: '%s | My App',
///     ),
///   );
///   runApp(MyApp());
/// }
/// ```
///
/// Then wrap your pages:
///
/// ```dart
/// SeoPage(
///   title: 'About Us',
///   description: 'Learn about our company',
///   child: AboutPageContent(),
/// )
/// ```
library;

export 'src/analytics/page_view_tracker.dart';
export 'src/analytics/providers/custom_provider.dart';
// ── Analytics ─────────────────────────────────
export 'src/analytics/seo_analytics.dart';
export 'src/core/config.dart';
export 'src/core/platform/platform_interface.dart' show RendererType;
export 'src/core/renderer_detector.dart';
// ── Core ──────────────────────────────────────
export 'src/core/webify_controller.dart';
export 'src/meta/canonical.dart';
export 'src/meta/meta_tag.dart';
export 'src/meta/og_tags.dart';
export 'src/meta/robots_meta.dart';
// ── Meta ──────────────────────────────────────
export 'src/meta/seo_head.dart';
export 'src/meta/twitter_card.dart';
export 'src/navigation/history_manager.dart';
export 'src/navigation/seo_aware_router.dart';
// ── Navigation ────────────────────────────────
export 'src/navigation/seo_route_observer.dart';
export 'src/prerender/html_shell_generator.dart';
// ── Prerender ─────────────────────────────────
export 'src/prerender/noscript_fallback.dart';
export 'src/prerender/prerender_config.dart';
export 'src/sitemap/robots_txt.dart';
export 'src/sitemap/sitemap_entry.dart';
// ── Sitemap ───────────────────────────────────
export 'src/sitemap/sitemap_generator.dart';
export 'src/sitemap/sitemap_index.dart';
export 'src/social/social_debug.dart';
// ── Social ────────────────────────────────────
export 'src/social/social_preview.dart';
// ── Structured Data ───────────────────────────
export 'src/structured_data/json_ld.dart';
export 'src/structured_data/schema_validator.dart';
export 'src/structured_data/schemas/article.dart';
export 'src/structured_data/schemas/breadcrumb.dart';
export 'src/structured_data/schemas/custom_schema.dart';
export 'src/structured_data/schemas/event.dart';
export 'src/structured_data/schemas/faq.dart';
export 'src/structured_data/schemas/local_business.dart';
export 'src/structured_data/schemas/organization.dart';
export 'src/structured_data/schemas/person.dart';
export 'src/structured_data/schemas/product.dart';
export 'src/structured_data/schemas/website.dart';
export 'src/utils/html_sanitizer.dart';
export 'src/utils/seo_validator.dart';
// ── Utils ─────────────────────────────────────
export 'src/utils/url_utils.dart';
export 'src/widgets/seo_debug_overlay.dart';
export 'src/widgets/seo_image.dart';
export 'src/widgets/seo_link.dart';
export 'src/widgets/seo_page.dart';
// ── Widgets ───────────────────────────────────
export 'src/widgets/seo_text.dart';

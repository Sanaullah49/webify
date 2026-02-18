/// Configuration for pre-rendering strategies.
///
/// Pre-rendering creates static HTML snapshots of your Flutter Web app
/// that search engine crawlers can read.
class PrerenderConfig {
  /// Whether pre-rendering is enabled
  final bool enabled;

  /// The pre-render service URL (e.g., Rendertron instance)
  final String? serviceUrl;

  /// User agents that should receive pre-rendered content
  final List<String> botUserAgents;

  /// Routes to exclude from pre-rendering
  final List<String> excludeRoutes;

  /// Cache duration for pre-rendered pages
  final Duration? cacheDuration;

  const PrerenderConfig({
    this.enabled = false,
    this.serviceUrl,
    this.botUserAgents = defaultBotUserAgents,
    this.excludeRoutes = const [],
    this.cacheDuration,
  });

  /// Default list of known bot user agents
  static const List<String> defaultBotUserAgents = [
    'googlebot',
    'bingbot',
    'yandexbot',
    'duckduckbot',
    'slurp', // Yahoo
    'baiduspider',
    'facebookexternalhit',
    'twitterbot',
    'rogerbot',
    'linkedinbot',
    'embedly',
    'quora link preview',
    'showyoubot',
    'outbrain',
    'pinterest',
    'slackbot',
    'vkShare',
    'W3C_Validator',
    'whatsapp',
    'telegrambot',
    'discordbot',
  ];
}

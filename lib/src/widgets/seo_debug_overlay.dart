import 'package:flutter/material.dart';

import '../core/platform/platform_interface.dart';
import '../core/webify_controller.dart';
import '../social/social_debug.dart';
import '../utils/seo_validator.dart';

/// Development overlay that shows current SEO state.
///
/// Wrap your app or a page with this during development
/// to see what meta tags and structured data are currently set.
///
/// ```dart
/// // In your app
/// SeoDebugOverlay(
///   enabled: kDebugMode,
///   child: MaterialApp(...),
/// )
/// ```
class SeoDebugOverlay extends StatefulWidget {
  /// The app or page content
  final Widget child;

  /// Whether the overlay is enabled
  final bool enabled;

  const SeoDebugOverlay({super.key, required this.child, this.enabled = true});

  @override
  State<SeoDebugOverlay> createState() => _SeoDebugOverlayState();
}

class _SeoDebugOverlayState extends State<SeoDebugOverlay> {
  bool _isPanelVisible = false;
  int _selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    if (!widget.enabled) return widget.child;
    if (!Webify.isInitialized) return widget.child;
    if (!Webify.instance.config.debugMode) return widget.child;

    return Directionality(
      textDirection: TextDirection.ltr,
      child: Stack(
        children: [
          widget.child,

          // Toggle button
          Positioned(bottom: 16, right: 16, child: _buildToggleButton()),

          // Debug panel
          if (_isPanelVisible)
            Positioned(bottom: 64, right: 16, child: _buildPanel()),
        ],
      ),
    );
  }

  Widget _buildToggleButton() {
    return Material(
      elevation: 8,
      borderRadius: BorderRadius.circular(28),
      color: _isPanelVisible ? Colors.red : Colors.blue,
      child: InkWell(
        borderRadius: BorderRadius.circular(28),
        onTap: () => setState(() => _isPanelVisible = !_isPanelVisible),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                _isPanelVisible ? Icons.close : Icons.search,
                color: Colors.white,
                size: 18,
              ),
              const SizedBox(width: 6),
              Text(
                _isPanelVisible ? 'Close' : 'SEO',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPanel() {
    return Material(
      elevation: 16,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 380,
        constraints: const BoxConstraints(maxHeight: 500),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(12),
                ),
              ),
              child: Row(
                children: [
                  const Icon(Icons.bug_report, size: 18, color: Colors.blue),
                  const SizedBox(width: 8),
                  const Text(
                    'Webify SEO Debug',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                  const Spacer(),
                  _buildRendererBadge(),
                ],
              ),
            ),

            // Tab bar
            _buildTabBar(),

            // Tab content
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(12),
                child: _buildTabContent(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRendererBadge() {
    final renderer = Webify.instance.platform.rendererType;
    final color = switch (renderer) {
      RendererType.canvasKit => Colors.orange,
      RendererType.html => Colors.green,
      RendererType.unknown => Colors.grey,
      RendererType.notWeb => Colors.grey,
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: color),
      ),
      child: Text(
        renderer.name,
        style: TextStyle(
          fontSize: 10,
          color: color,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildTabBar() {
    final tabs = ['Meta', 'Social', 'Audit'];

    return Container(
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
      ),
      child: Row(
        children: tabs.asMap().entries.map((entry) {
          final isSelected = _selectedTab == entry.key;
          return Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _selectedTab = entry.key),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: isSelected ? Colors.blue : Colors.transparent,
                      width: 2,
                    ),
                  ),
                ),
                child: Text(
                  entry.value,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: isSelected
                        ? FontWeight.bold
                        : FontWeight.normal,
                    color: isSelected ? Colors.blue : Colors.grey,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildTabContent() {
    switch (_selectedTab) {
      case 0:
        return _buildMetaTab();
      case 1:
        return const SocialDebugPanel();
      case 2:
        return _buildAuditTab();
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildMetaTab() {
    final webify = Webify.instance;
    final meta = webify.currentMeta;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _infoRow('Platform', webify.platform.isWeb ? 'Web' : 'Non-Web'),
        _infoRow('Renderer', webify.platform.rendererType.name),
        _infoRow('URL', webify.platform.currentUrl),
        _infoRow('Path', webify.platform.currentPath),

        const Divider(height: 24),

        _infoRow('Title', webify.currentTitle ?? '(not set)'),

        const Divider(height: 24),

        const Text(
          'Meta Tags',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
        ),
        const SizedBox(height: 8),

        if (meta.isEmpty)
          Text(
            'No meta tags set',
            style: TextStyle(
              fontStyle: FontStyle.italic,
              color: Colors.grey.shade500,
              fontSize: 12,
            ),
          )
        else
          ...meta.entries.map((e) => _infoRow(e.key, e.value)),
      ],
    );
  }

  Widget _buildAuditTab() {
    final results = SeoValidator.audit();

    if (results.isEmpty) {
      return const Column(
        children: [
          SizedBox(height: 20),
          Icon(Icons.check_circle, color: Colors.green, size: 48),
          SizedBox(height: 12),
          Text(
            'All SEO checks passed!',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.green,
            ),
          ),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: results.map((result) {
        final icon = switch (result.severity) {
          AuditSeverity.error => Icons.error,
          AuditSeverity.warning => Icons.warning,
          AuditSeverity.info => Icons.info,
        };
        final color = switch (result.severity) {
          AuditSeverity.error => Colors.red,
          AuditSeverity.warning => Colors.orange,
          AuditSeverity.info => Colors.blue,
        };

        return Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, size: 16, color: color),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(result.message, style: const TextStyle(fontSize: 12)),
                    if (result.fix != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: Text(
                          '💡 ${result.fix}',
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 11,
                fontFamily: 'monospace',
                color: Colors.indigo,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 11, fontFamily: 'monospace'),
            ),
          ),
        ],
      ),
    );
  }
}

/// Default analytics events emitted by design-system components.
///
/// The design system has no analytics SDK dependency: the client injects a
/// [DsAnalyticsLogger] (e.g. forwarding to Firebase Analytics) once at
/// startup. Until then every event is a no-op, so DS changes are safe to
/// ship before the client wiring lands.
///
/// Taxonomy: event name is `component_<action>` (`component_tap`,
/// `component_select`), parameters carry `component` (widget type),
/// `label` (client-set instance label, snake_case) and `page` (current
/// screen, set by the client shell). Labels distinguish instances; never
/// put personal data in a label or value.
typedef DsAnalyticsLogger = void Function(
  String name,
  Map<String, Object> parameters,
);

abstract final class DsAnalytics {
  static DsAnalyticsLogger? _logger;

  /// Current screen name, maintained by the client shell (e.g. AppPage).
  static String? page;

  static void configure(DsAnalyticsLogger? logger) => _logger = logger;

  static void log(
    String action, {
    required String component,
    required String label,
    Map<String, Object> extra = const <String, Object>{},
  }) {
    final DsAnalyticsLogger? logger = _logger;
    if (logger == null || label.trim().isEmpty) return;
    logger('component_$action', <String, Object>{
      'component': component,
      'label': sanitize(label),
      if (page != null && page!.isNotEmpty) 'page': sanitize(page!),
      ...extra,
    });
  }

  /// Firebase-safe snake_case: lowercase, non-alphanumerics to `_`,
  /// collapsed and trimmed, capped at 100 chars.
  static String sanitize(String value) {
    final String cleaned = value
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9]+'), '_')
        .replaceAll(RegExp(r'^_+|_+$'), '');
    return cleaned.length <= 100 ? cleaned : cleaned.substring(0, 100);
  }
}

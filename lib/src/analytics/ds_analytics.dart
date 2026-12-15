/// Default component analytics without a Firebase dependency in the DS.
/// The client wires [configure] once; until then every call is a no-op.
/// Labels come from the client so events stay distinguishable.
class DsAnalytics {
  DsAnalytics._();

  static void Function(String name, Map<String, Object> parameters)? _handler;
  static String? _page;

  static void configure(
    void Function(String name, Map<String, Object> parameters) handler,
  ) =>
      _handler = handler;

  static void setPage(String? page) => _page = page;

  static void componentTap(String component, String label) {
    _handler?.call('component_tap', <String, Object>{
      'component': component,
      'label': label,
      if (_page != null) 'page': _page!,
    });
  }

  static void componentSelect(String component, String label) {
    _handler?.call('component_select', <String, Object>{
      'component': component,
      'label': label,
      if (_page != null) 'page': _page!,
    });
  }
}

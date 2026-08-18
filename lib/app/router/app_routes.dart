/// Centralized route names and argument types for the app's [Navigator].
abstract final class AppRoutes {
  static const String overview = '/';
  static const String organDetail = '/organ';
  static const String metricDetail = '/metric';
}

/// Strongly-typed arguments passed to the organ-detail route.
class OrganDetailArgs {
  const OrganDetailArgs(this.organId);
  final String organId;
}

/// Strongly-typed arguments passed to the metric-detail route.
class MetricDetailArgs {
  const MetricDetailArgs(this.metricId);
  final String metricId;
}

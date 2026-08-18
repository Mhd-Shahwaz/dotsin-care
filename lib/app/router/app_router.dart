import 'package:flutter/material.dart';

import '../../features/health_overview/view/health_overview_page.dart';
import '../../features/metric_detail/view/metric_detail_page.dart';
import '../../features/organ_detail/view/organ_detail_page.dart';
import 'app_routes.dart';

/// Central [onGenerateRoute] with a shared fade-through + slide transition so
/// every push feels consistent and smooth.
abstract final class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.overview:
        return _page(const HealthOverviewPage(), settings);

      case AppRoutes.organDetail:
        final String organId =
            (settings.arguments as OrganDetailArgs?)?.organId ?? 'heart';
        return _page(OrganDetailPage(organId: organId), settings);

      case AppRoutes.metricDetail:
        final String metricId =
            (settings.arguments as MetricDetailArgs?)?.metricId ?? 'mentzer';
        return _page(MetricDetailPage(metricId: metricId), settings);

      default:
        return _page(
          const Scaffold(body: Center(child: Text('Route not found'))),
          settings,
        );
    }
  }

  static PageRouteBuilder<dynamic> _page(Widget child, RouteSettings settings) {
    return PageRouteBuilder<dynamic>(
      settings: settings,
      transitionDuration: const Duration(milliseconds: 420),
      reverseTransitionDuration: const Duration(milliseconds: 320),
      pageBuilder: (_, __, ___) => child,
      transitionsBuilder: (_, Animation<double> animation, __, Widget child) {
        final Animation<double> curved =
            CurvedAnimation(parent: animation, curve: Curves.easeOutCubic);
        return FadeTransition(
          opacity: curved,
          child: SlideTransition(
            position: Tween<Offset>(begin: const Offset(0, 0.04), end: Offset.zero).animate(curved),
            child: child,
          ),
        );
      },
    );
  }
}

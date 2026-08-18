import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../core/theme/app_theme.dart';
import '../data/repositories/health_repository.dart';
import 'router/app_router.dart';
import 'router/app_routes.dart';

/// Root widget: provides the [HealthRepository] to the whole tree and wires up
/// the theme and router.
class HealthDataHubApp extends StatelessWidget {
  const HealthDataHubApp({super.key, required this.repository});

  final HealthRepository repository;

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.light);
    return RepositoryProvider<HealthRepository>.value(
      value: repository,
      child: MaterialApp(
        title: 'Health Data Hub',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.dark,
        initialRoute: AppRoutes.overview,
        onGenerateRoute: AppRouter.onGenerateRoute,
      ),
    );
  }
}

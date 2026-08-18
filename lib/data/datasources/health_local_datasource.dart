import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

import '../../core/constants/app_assets.dart';

/// Reads the bundled JSON fixture from the asset bundle.
///
/// Abstracting the source behind an interface keeps the repository testable
/// (swap in an in-memory fake) and makes a future switch to a real API a
/// one-class change.
abstract interface class HealthLocalDataSource {
  Future<Map<String, dynamic>> loadHealthData();
}

class AssetHealthLocalDataSource implements HealthLocalDataSource {
  const AssetHealthLocalDataSource({this.assetPath = AppAssets.healthDataJson});

  final String assetPath;

  @override
  Future<Map<String, dynamic>> loadHealthData() async {
    final String raw = await rootBundle.loadString(assetPath);
    return json.decode(raw) as Map<String, dynamic>;
  }
}

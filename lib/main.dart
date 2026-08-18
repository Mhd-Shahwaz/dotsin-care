import 'package:flutter/material.dart';

import 'app/app.dart';
import 'data/repositories/health_repository.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(HealthDataHubApp(repository: HealthRepositoryImpl()));
}

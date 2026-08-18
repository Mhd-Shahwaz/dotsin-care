import '../datasources/health_local_datasource.dart';
import '../models/health_data.dart';
import '../models/metric_detail.dart';
import '../models/organ.dart';

/// Domain gateway to health data.
///
/// Parses the raw JSON into typed models and caches the result so repeated
/// screen loads are instant. Cubits depend on this abstraction, never on the
/// data source directly.
abstract interface class HealthRepository {
  Future<HealthData> getHealthData();
  Future<Organ> getOrgan(String id);
  Future<MetricDetail?> getMetricDetail(String id);
}

class HealthRepositoryImpl implements HealthRepository {
  HealthRepositoryImpl({HealthLocalDataSource? dataSource})
      : _dataSource = dataSource ?? const AssetHealthLocalDataSource();

  final HealthLocalDataSource _dataSource;
  HealthData? _cache;

  Future<HealthData> _load() async {
    return _cache ??= HealthData.fromJson(await _dataSource.loadHealthData());
  }

  @override
  Future<HealthData> getHealthData() => _load();

  @override
  Future<Organ> getOrgan(String id) async => (await _load()).organById(id);

  @override
  Future<MetricDetail?> getMetricDetail(String id) async =>
      (await _load()).metricById(id);
}

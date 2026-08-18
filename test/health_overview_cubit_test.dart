import 'package:bloc_test/bloc_test.dart';
import 'package:dotsin_care/data/models/health_data.dart';
import 'package:dotsin_care/data/models/metric_detail.dart';
import 'package:dotsin_care/data/models/organ.dart';
import 'package:dotsin_care/data/repositories/health_repository.dart';
import 'package:dotsin_care/features/health_overview/cubit/health_overview_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

/// In-memory repository so cubit tests never touch the asset bundle.
class _FakeRepository implements HealthRepository {
  _FakeRepository(this._data);
  final HealthData _data;

  @override
  Future<HealthData> getHealthData() async => _data;

  @override
  Future<Organ> getOrgan(String id) async => _data.organById(id);

  @override
  Future<MetricDetail?> getMetricDetail(String id) async => _data.metricById(id);
}

HealthData _sampleData() => HealthData.fromJson(<String, dynamic>{
      'overview': <String, dynamic>{
        'title': 'Phenotype',
        'medication': <String, dynamic>{
          'series': <dynamic>[
            <String, dynamic>{'id': 'dopamine', 'label': 'Dopamine', 'points': <dynamic>[]},
            <String, dynamic>{'id': 'serotonin', 'label': 'Serotonin', 'points': <dynamic>[]},
          ],
        },
        'dna': <String, dynamic>{},
        'immune': <String, dynamic>{},
      },
      'organs': <dynamic>[],
      'metricDetails': <String, dynamic>{},
    });

void main() {
  late HealthRepository repo;

  setUp(() => repo = _FakeRepository(_sampleData()));

  blocTest<HealthOverviewCubit, HealthOverviewState>(
    'load() emits loading then success with data',
    build: () => HealthOverviewCubit(repo),
    act: (HealthOverviewCubit c) => c.load(),
    expect: () => <Matcher>[
      isA<HealthOverviewState>().having((HealthOverviewState s) => s.status, 'status', LoadStatus.loading),
      isA<HealthOverviewState>().having((HealthOverviewState s) => s.status, 'status', LoadStatus.success),
    ],
  );

  blocTest<HealthOverviewCubit, HealthOverviewState>(
    'selectTab switches the active tab',
    build: () => HealthOverviewCubit(repo),
    act: (HealthOverviewCubit c) => c.selectTab(OverviewTab.genotype),
    expect: () => <Matcher>[
      isA<HealthOverviewState>().having((HealthOverviewState s) => s.tab, 'tab', OverviewTab.genotype),
    ],
  );

  blocTest<HealthOverviewCubit, HealthOverviewState>(
    'toggleOrganMenu flips the menu open flag',
    build: () => HealthOverviewCubit(repo),
    act: (HealthOverviewCubit c) => c.toggleOrganMenu(),
    expect: () => <Matcher>[
      isA<HealthOverviewState>().having((HealthOverviewState s) => s.organMenuOpen, 'organMenuOpen', true),
    ],
  );

  test('activeSeries resolves the selected id and falls back safely', () async {
    final HealthOverviewCubit cubit = HealthOverviewCubit(repo);
    await cubit.load();
    expect(cubit.state.activeSeries?.id, 'dopamine');
    cubit.selectSeries('serotonin');
    expect(cubit.state.activeSeries?.id, 'serotonin');
  });
}

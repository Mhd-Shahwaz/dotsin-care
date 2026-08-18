part of 'health_overview_cubit.dart';

enum OverviewTab { genotype, phenotype }

enum LoadStatus { initial, loading, success, failure }

class HealthOverviewState extends Equatable {
  const HealthOverviewState({
    this.status = LoadStatus.initial,
    this.data,
    this.tab = OverviewTab.phenotype,
    this.seriesId = 'dopamine',
    this.organMenuOpen = false,
    this.error,
  });

  final LoadStatus status;
  final HealthData? data;
  final OverviewTab tab;
  final String seriesId;
  final bool organMenuOpen;
  final String? error;

  bool get isLoading => status == LoadStatus.loading || status == LoadStatus.initial;

  /// The currently-selected medication series, resilient to a missing id.
  ChartSeries? get activeSeries {
    final List<ChartSeries> all = data?.overview.chart.series ?? const <ChartSeries>[];
    if (all.isEmpty) return null;
    return all.firstWhere(
      (ChartSeries s) => s.id == seriesId,
      orElse: () => all.first,
    );
  }

  HealthOverviewState copyWith({
    LoadStatus? status,
    HealthData? data,
    OverviewTab? tab,
    String? seriesId,
    bool? organMenuOpen,
    String? error,
  }) {
    return HealthOverviewState(
      status: status ?? this.status,
      data: data ?? this.data,
      tab: tab ?? this.tab,
      seriesId: seriesId ?? this.seriesId,
      organMenuOpen: organMenuOpen ?? this.organMenuOpen,
      error: error ?? this.error,
    );
  }

  @override
  List<Object?> get props => <Object?>[status, data, tab, seriesId, organMenuOpen, error];
}

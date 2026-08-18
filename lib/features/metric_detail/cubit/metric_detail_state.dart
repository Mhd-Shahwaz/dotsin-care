part of 'metric_detail_cubit.dart';

enum MetricStatus { initial, loading, success, failure }

class MetricDetailState extends Equatable {
  const MetricDetailState({
    this.status = MetricStatus.initial,
    this.detail,
    this.expandedIndex = 0,
    this.error,
  });

  final MetricStatus status;
  final MetricDetail? detail;

  /// Index of the currently expanded parameter card, or -1 for none.
  final int expandedIndex;
  final String? error;

  bool get isLoading => status == MetricStatus.initial || status == MetricStatus.loading;

  MetricDetailState copyWith({
    MetricStatus? status,
    MetricDetail? detail,
    int? expandedIndex,
    String? error,
  }) {
    return MetricDetailState(
      status: status ?? this.status,
      detail: detail ?? this.detail,
      expandedIndex: expandedIndex ?? this.expandedIndex,
      error: error ?? this.error,
    );
  }

  @override
  List<Object?> get props => <Object?>[status, detail, expandedIndex, error];
}

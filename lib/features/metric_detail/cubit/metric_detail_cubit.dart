import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/models/metric_detail.dart';
import '../../../data/repositories/health_repository.dart';

part 'metric_detail_state.dart';

/// Loads a metric's speedometer detail and tracks which parameter card is
/// expanded (only one open at a time).
class MetricDetailCubit extends Cubit<MetricDetailState> {
  MetricDetailCubit(this._repository) : super(const MetricDetailState());

  final HealthRepository _repository;

  Future<void> load(String metricId) async {
    emit(state.copyWith(status: MetricStatus.loading));
    try {
      final MetricDetail? detail = await _repository.getMetricDetail(metricId);
      if (detail == null) {
        emit(state.copyWith(status: MetricStatus.failure, error: 'Metric not found'));
        return;
      }
      emit(state.copyWith(status: MetricStatus.success, detail: detail));
    } catch (e) {
      emit(state.copyWith(status: MetricStatus.failure, error: e.toString()));
    }
  }

  void toggleParameter(int index) {
    emit(state.copyWith(expandedIndex: state.expandedIndex == index ? -1 : index));
  }
}

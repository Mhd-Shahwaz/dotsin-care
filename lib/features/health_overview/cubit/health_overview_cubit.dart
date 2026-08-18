import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/models/chart_series.dart';
import '../../../data/models/health_data.dart';
import '../../../data/repositories/health_repository.dart';

part 'health_overview_state.dart';

/// Drives the Phenotype/Genotype landing screen: loads the data set and owns
/// the UI toggles (active tab, selected medication series, organ menu).
class HealthOverviewCubit extends Cubit<HealthOverviewState> {
  HealthOverviewCubit(this._repository) : super(const HealthOverviewState());

  final HealthRepository _repository;

  Future<void> load() async {
    emit(state.copyWith(status: LoadStatus.loading));
    try {
      final HealthData data = await _repository.getHealthData();
      emit(state.copyWith(status: LoadStatus.success, data: data));
    } catch (e) {
      emit(state.copyWith(status: LoadStatus.failure, error: e.toString()));
    }
  }

  void selectTab(OverviewTab tab) {
    if (tab == state.tab) return;
    emit(state.copyWith(tab: tab));
  }

  void selectSeries(String seriesId) {
    if (seriesId == state.seriesId) return;
    emit(state.copyWith(seriesId: seriesId));
  }

  void toggleOrganMenu() => emit(state.copyWith(organMenuOpen: !state.organMenuOpen));

  void setOrganMenu(bool open) {
    if (open == state.organMenuOpen) return;
    emit(state.copyWith(organMenuOpen: open));
  }
}

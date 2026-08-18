import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/models/organ.dart';
import '../../../data/repositories/health_repository.dart';

part 'organ_detail_state.dart';

/// Loads a single organ dossier for the detail screen.
class OrganDetailCubit extends Cubit<OrganDetailState> {
  OrganDetailCubit(this._repository) : super(const OrganDetailState());

  final HealthRepository _repository;

  Future<void> load(String organId) async {
    emit(state.copyWith(status: OrganStatus.loading));
    try {
      final Organ organ = await _repository.getOrgan(organId);
      emit(state.copyWith(status: OrganStatus.success, organ: organ));
    } catch (e) {
      emit(state.copyWith(status: OrganStatus.failure, error: e.toString()));
    }
  }

  void toggleMenu() => emit(state.copyWith(menuOpen: !state.menuOpen));

  void setMenu(bool open) {
    if (open == state.menuOpen) return;
    emit(state.copyWith(menuOpen: open));
  }
}

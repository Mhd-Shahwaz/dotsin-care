part of 'organ_detail_cubit.dart';

enum OrganStatus { initial, loading, success, failure }

class OrganDetailState extends Equatable {
  const OrganDetailState({
    this.status = OrganStatus.initial,
    this.organ,
    this.menuOpen = false,
    this.error,
  });

  final OrganStatus status;
  final Organ? organ;
  final bool menuOpen;
  final String? error;

  bool get isLoading => status == OrganStatus.initial || status == OrganStatus.loading;

  OrganDetailState copyWith({
    OrganStatus? status,
    Organ? organ,
    bool? menuOpen,
    String? error,
  }) {
    return OrganDetailState(
      status: status ?? this.status,
      organ: organ ?? this.organ,
      menuOpen: menuOpen ?? this.menuOpen,
      error: error ?? this.error,
    );
  }

  @override
  List<Object?> get props => <Object?>[status, organ, menuOpen, error];
}

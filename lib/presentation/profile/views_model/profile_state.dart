import 'package:equatable/equatable.dart';
import 'package:otex_app/core/state_status/state_status.dart';
import 'package:otex_app/domain/entities/package/package_entity.dart';

final class ProfileState extends Equatable {
  final StateStatus<List<PackageEntity>> packagesStatus;
  final List<bool> selectedPackages;
  const ProfileState({
    this.packagesStatus = const StateStatus.initial(),
    this.selectedPackages = const [false, true, true, false],
  });

  ProfileState copyWith({
    StateStatus<List<PackageEntity>>? packagesStatus,
    List<bool>? selectedPackages,
  }) {
    return ProfileState(
      packagesStatus: packagesStatus ?? this.packagesStatus,
      selectedPackages: selectedPackages ?? this.selectedPackages,
    );
  }

  @override
  List<Object?> get props => [packagesStatus, selectedPackages];
}

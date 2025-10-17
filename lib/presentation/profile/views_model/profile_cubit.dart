import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:otex_app/core/result/api_result.dart';
import 'package:otex_app/core/state_status/state_status.dart';
import 'package:otex_app/domain/entities/package/package_entity.dart';
import 'package:otex_app/domain/use_cases/fetch_all_packages/fetch_all_packages_use_case.dart';
import 'package:otex_app/presentation/profile/views_model/profile_intent.dart';
import 'package:otex_app/presentation/profile/views_model/profile_state.dart';

@injectable
class ProfileCubit extends Cubit<ProfileState> {
  final FetchAllPackagesUseCase _fetchAllPackagesUseCase;
  ProfileCubit(this._fetchAllPackagesUseCase) : super(const ProfileState());

  Future<void> doIntent({required ProfileIntent intent}) async {
    switch (intent) {
      case LoadProfileDataIntent():
        await _onInit();
        break;
      case TogglePackageIntent():
        _togglePackage(packageId: intent.packageId);
        break;
    }
  }

  Future<void> _onInit() async {
    await _fetchAllPackages();
  }

  Future<void> _fetchAllPackages() async {
    emit(state.copyWith(packagesStatus: const StateStatus.loading()));
    final result = await _fetchAllPackagesUseCase.call();
    if (isClosed) return;
    switch (result) {
      case Success<List<PackageEntity>>():
        emit(state.copyWith(packagesStatus: StateStatus.success(result.data)));
        break;
      case Failure<List<PackageEntity>>():
        emit(
          state.copyWith(
            packagesStatus: StateStatus.failure(result.responseException),
          ),
        );
        emit(state.copyWith(packagesStatus: const StateStatus.initial()));
        break;
    }
  }

  void _togglePackage({required int packageId}) {
    switch (packageId) {
      case 0:
        _toggleEssentialPackage();
        break;
      case 1:
        _toggleExtraPackage();
        break;
      case 2:
        _togglePlusPackage();
        break;
      case 3:
        _toggleSuperPackage();
        break;
    }
  }

  void _toggleEssentialPackage() {
    emit(
      state.copyWith(
        selectedPackages: [
          !state.selectedPackages[0],
          state.selectedPackages[1],
          state.selectedPackages[2],
          state.selectedPackages[3],
        ],
      ),
    );
  }

  void _toggleExtraPackage() {
    emit(
      state.copyWith(
        selectedPackages: [
          state.selectedPackages[0],
          !state.selectedPackages[1],
          state.selectedPackages[2],
          state.selectedPackages[3],
        ],
      ),
    );
  }

  void _togglePlusPackage() {
    emit(
      state.copyWith(
        selectedPackages: [
          state.selectedPackages[0],
          state.selectedPackages[1],
          !state.selectedPackages[2],
          state.selectedPackages[3],
        ],
      ),
    );
  }

  void _toggleSuperPackage() {
    emit(
      state.copyWith(
        selectedPackages: [
          state.selectedPackages[0],
          state.selectedPackages[1],
          state.selectedPackages[2],
          !state.selectedPackages[3],
        ],
      ),
    );
  }
}

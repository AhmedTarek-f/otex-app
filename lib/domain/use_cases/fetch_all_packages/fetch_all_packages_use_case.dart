import 'package:injectable/injectable.dart';
import 'package:otex_app/core/result/api_result.dart';
import 'package:otex_app/domain/entities/package/package_entity.dart';
import 'package:otex_app/domain/repositories/profile/profile_repository.dart';

@injectable
class FetchAllPackagesUseCase {
  final ProfileRepository _profileRepository;
  const FetchAllPackagesUseCase(this._profileRepository);
  Future<Result<List<PackageEntity>>> call() async {
    return await _profileRepository.fetchAllPackages();
  }
}

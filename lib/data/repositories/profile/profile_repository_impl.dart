import 'package:injectable/injectable.dart';
import 'package:otex_app/core/result/api_result.dart';
import 'package:otex_app/data/data_source/profile/local_data_source/profile_local_data_source.dart';
import 'package:otex_app/domain/entities/package/package_entity.dart';
import 'package:otex_app/domain/repositories/profile/profile_repository.dart';

@Injectable(as: ProfileRepository)
final class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileLocalDataSource _profileLocalDataSource;
  const ProfileRepositoryImpl(this._profileLocalDataSource);

  @override
  Future<Result<List<PackageEntity>>> fetchAllPackages() async {
    return await _profileLocalDataSource.fetchAllPackages();
  }
}

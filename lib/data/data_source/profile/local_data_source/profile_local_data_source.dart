import 'package:otex_app/core/result/api_result.dart';
import 'package:otex_app/domain/entities/package/package_entity.dart';

abstract interface class ProfileLocalDataSource {
  Future<Result<List<PackageEntity>>> fetchAllPackages();
}

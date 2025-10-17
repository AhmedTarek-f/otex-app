import 'package:injectable/injectable.dart';
import 'package:otex_app/core/constants/const_keys.dart';
import 'package:otex_app/core/result/api_result.dart';
import 'package:otex_app/data/data_source/profile/local_data_source/profile_local_data_source.dart';
import 'package:otex_app/data/models/package/package_model.dart';
import 'package:otex_app/domain/entities/package/package_entity.dart';
import 'package:sqflite/sqflite.dart';

@Injectable(as: ProfileLocalDataSource)
final class ProfileLocalDataSourceImpl implements ProfileLocalDataSource {
  final Database _database;
  const ProfileLocalDataSourceImpl(this._database);

  @override
  Future<Result<List<PackageEntity>>> fetchAllPackages() async {
    return await executeApi(() async {
      final result = await _database.query(ConstKeys.packagesTable);
      final packages = result
          .map((package) => PackageModel.fromJson(package).toPackageEntity())
          .toList();
      return packages;
    });
  }
}

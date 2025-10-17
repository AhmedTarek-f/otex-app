import 'package:injectable/injectable.dart';
import 'package:otex_app/core/result/api_result.dart';
import 'package:otex_app/data/data_source/home/local_data_source/home_local_data_source.dart';
import 'package:otex_app/domain/entities/category/category_entity.dart';
import 'package:otex_app/domain/entities/category_type/category_type_entity.dart';
import 'package:otex_app/domain/entities/product/product_entity.dart';
import 'package:otex_app/domain/repositories/home/home_repository.dart';

@Injectable(as: HomeRepository)
final class HomeRepositoryImpl implements HomeRepository {
  final HomeLocalDataSource _homeLocalDataSource;
  const HomeRepositoryImpl(this._homeLocalDataSource);

  @override
  Future<Result<List<CategoryEntity>>> fetchAllCategories() async {
    return await _homeLocalDataSource.fetchAllCategories();
  }

  @override
  Future<Result<List<CategoryTypeEntity>>> fetchAllCategoriesType() async {
    return await _homeLocalDataSource.fetchAllCategoriesType();
  }

  @override
  Future<Result<List<ProductEntity>>> fetchAllProducts() async {
    return await _homeLocalDataSource.fetchAllProducts();
  }
}

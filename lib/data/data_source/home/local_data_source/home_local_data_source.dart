import 'package:otex_app/core/result/api_result.dart';
import 'package:otex_app/domain/entities/category/category_entity.dart';
import 'package:otex_app/domain/entities/category_type/category_type_entity.dart';
import 'package:otex_app/domain/entities/product/product_entity.dart';

abstract interface class HomeLocalDataSource {
  Future<Result<List<CategoryEntity>>> fetchAllCategories();
  Future<Result<List<CategoryTypeEntity>>> fetchAllCategoriesType();
  Future<Result<List<ProductEntity>>> fetchAllProducts();
}

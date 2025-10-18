import 'package:injectable/injectable.dart';
import 'package:otex_app/core/constants/const_keys.dart';
import 'package:otex_app/core/result/api_result.dart';
import 'package:otex_app/data/data_source/home/local_data_source/home_local_data_source.dart';
import 'package:otex_app/data/models/category/category_model.dart';
import 'package:otex_app/data/models/category_type/category_type_model.dart';
import 'package:otex_app/data/models/product/product_model.dart';
import 'package:otex_app/domain/entities/category/category_entity.dart';
import 'package:otex_app/domain/entities/category_type/category_type_entity.dart';
import 'package:otex_app/domain/entities/product/product_entity.dart';
import 'package:sqflite/sqflite.dart';

@Injectable(as: HomeLocalDataSource)
final class HomeLocalDataSourceImpl implements HomeLocalDataSource {
  final Database _database;
  const HomeLocalDataSourceImpl(this._database);

  @override
  Future<Result<List<CategoryEntity>>> fetchAllCategories() async {
    return await executeApi(() async {
      final result = await _database.query(ConstKeys.categoriesTable);
      final categories = result
          .map(
            (category) => CategoryModel.fromJson(category).toCategoryEntity(),
          )
          .toList();
      return categories;
    });
  }

  @override
  Future<Result<List<CategoryTypeEntity>>> fetchAllCategoriesType() async {
    return await executeApi(() async {
      final result = await _database.query(ConstKeys.categoriesTypeTable);
      final categoriesType = result
          .map(
            (categoryType) =>
                CategoryTypeModel.fromJson(categoryType).toCategoryTypeEntity(),
          )
          .toList();
      return categoriesType;
    });
  }

  @override
  Future<Result<List<ProductEntity>>> fetchAllProducts() async {
    return await executeApi(() async {
      final result = await _database.query(ConstKeys.productsTable);
      final products = result
          .map((product) => ProductModel.fromJson(product).toProductEntity())
          .toList();
      return products;
    });
  }
}

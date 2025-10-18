import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:otex_app/core/constants/const_keys.dart';
import 'package:otex_app/core/result/api_result.dart';
import 'package:otex_app/data/data_source/home/local_data_source/home_local_data_source_impl.dart';
import 'package:otex_app/data/models/category/category_model.dart';
import 'package:otex_app/data/models/category_type/category_type_model.dart';
import 'package:otex_app/data/models/product/product_model.dart';
import 'package:otex_app/domain/entities/category/category_entity.dart';
import 'package:otex_app/domain/entities/category_type/category_type_entity.dart';
import 'package:otex_app/domain/entities/product/product_entity.dart';
import 'package:sqflite/sqflite.dart';

import 'home_local_data_source_impl_test.mocks.dart';

@GenerateMocks([Database])
void main() async {
  TestWidgetsFlutterBinding.ensureInitialized();
  late final MockDatabase mockDatabase;
  late final HomeLocalDataSourceImpl homeLocalDataSourceImpl;
  late final List<CategoryEntity> expectedCategoriesData;
  late final List<CategoryTypeEntity> expectedCategoriesTypeData;
  late final List<ProductEntity> expectedProductsData;
  setUpAll(() async {
    mockDatabase = MockDatabase();

    homeLocalDataSourceImpl = HomeLocalDataSourceImpl(mockDatabase);
  });
  test(
    'when call fetchAllCategories it should be called successfully from Database and returns a list of CategoryEntity',
    () async {
      // Arrange
      final mockDbResponse = [
        {
          ConstKeys.categoryIdColumn: 1,
          ConstKeys.categoryNameColumn: "Flowers",
        },
        {ConstKeys.categoryIdColumn: 2, ConstKeys.categoryNameColumn: "Food"},
      ];
      expectedCategoriesData = mockDbResponse
          .map(
            (category) => CategoryModel.fromJson(category).toCategoryEntity(),
          )
          .toList();
      provideDummy<Result<List<CategoryEntity>>>(
        Success(expectedCategoriesData),
      );
      when(
        mockDatabase.query(ConstKeys.categoriesTable),
      ).thenAnswer((_) async => mockDbResponse);

      // Act
      final result = await homeLocalDataSourceImpl.fetchAllCategories();

      // assert
      verify(mockDatabase.query(ConstKeys.categoriesTable)).called(1);
      expect(result, isA<Success<List<CategoryEntity>>>());
      final successResult = result as Success<List<CategoryEntity>>;
      expect(
        successResult.data.elementAt(0).id,
        equals(expectedCategoriesData.elementAt(0).id),
      );
      expect(
        successResult.data.elementAt(0).name,
        equals(expectedCategoriesData.elementAt(0).name),
      );
      expect(
        successResult.data.elementAt(1).id,
        equals(expectedCategoriesData.elementAt(1).id),
      );
      expect(
        successResult.data.elementAt(1).name,
        equals(expectedCategoriesData.elementAt(1).name),
      );
    },
  );

  test(
    'when call fetchAllCategoriesType it should be called successfully from Database and returns a list of CategoryTypeEntity',
    () async {
      // Arrange
      final mockDbResponse = [
        {
          ConstKeys.categoryTypeIdColumn: 1,
          ConstKeys.categoryTypeNameColumn: 'Roses',
          ConstKeys.categoryTypeImageColumn: 'roses image',
        },
        {
          ConstKeys.categoryTypeIdColumn: 2,
          ConstKeys.categoryTypeNameColumn: 'Tulips',
          ConstKeys.categoryTypeImageColumn: 'tulips image',
        },
      ];
      expectedCategoriesTypeData = mockDbResponse
          .map(
            (categoryType) =>
                CategoryTypeModel.fromJson(categoryType).toCategoryTypeEntity(),
          )
          .toList();
      provideDummy<Result<List<CategoryTypeEntity>>>(
        Success(expectedCategoriesTypeData),
      );
      when(
        mockDatabase.query(ConstKeys.categoriesTypeTable),
      ).thenAnswer((_) async => mockDbResponse);

      // Act
      final result = await homeLocalDataSourceImpl.fetchAllCategoriesType();

      // assert
      verify(mockDatabase.query(ConstKeys.categoriesTypeTable)).called(1);
      expect(result, isA<Success<List<CategoryTypeEntity>>>());
      final successResult = result as Success<List<CategoryTypeEntity>>;
      expect(
        successResult.data.elementAt(0).id,
        equals(expectedCategoriesTypeData.elementAt(0).id),
      );
      expect(
        successResult.data.elementAt(0).name,
        equals(expectedCategoriesTypeData.elementAt(0).name),
      );
      expect(
        successResult.data.elementAt(0).image,
        equals(expectedCategoriesTypeData.elementAt(0).image),
      );
      expect(
        successResult.data.elementAt(1).id,
        equals(expectedCategoriesTypeData.elementAt(1).id),
      );
      expect(
        successResult.data.elementAt(1).name,
        equals(expectedCategoriesTypeData.elementAt(1).name),
      );
      expect(
        successResult.data.elementAt(1).image,
        equals(expectedCategoriesTypeData.elementAt(1).image),
      );
    },
  );

  test(
    'when call fetchAllProducts it should be called successfully from Database and returns a list of ProductEntity',
    () async {
      // Arrange
      final mockDbResponse = [
        {
          ConstKeys.productIdColumn: 1,
          ConstKeys.productNameColumn: 'Red Rose Bouquet',
          ConstKeys.productImageColumn: 'rose image',
          ConstKeys.productOfferPriceColumn: '150',
          ConstKeys.productPriceColumn: '200',
          ConstKeys.productSoldUnitsColumn: 45.0,
        },
        {
          ConstKeys.productIdColumn: 2,
          ConstKeys.productNameColumn: 'Tulip Basket',
          ConstKeys.productImageColumn: 'tulip basket image',
          ConstKeys.productOfferPriceColumn: '250',
          ConstKeys.productPriceColumn: '300',
          ConstKeys.productSoldUnitsColumn: 72.0,
        },
      ];
      expectedProductsData = mockDbResponse
          .map((product) => ProductModel.fromJson(product).toProductEntity())
          .toList();
      provideDummy<Result<List<ProductEntity>>>(Success(expectedProductsData));
      when(
        mockDatabase.query(ConstKeys.productsTable),
      ).thenAnswer((_) async => mockDbResponse);

      // Act
      final result = await homeLocalDataSourceImpl.fetchAllProducts();

      // assert
      verify(mockDatabase.query(ConstKeys.productsTable)).called(1);
      expect(result, isA<Success<List<ProductEntity>>>());
      final successResult = result as Success<List<ProductEntity>>;
      expect(
        successResult.data.elementAt(0).id,
        equals(expectedProductsData.elementAt(0).id),
      );
      expect(
        successResult.data.elementAt(0).name,
        equals(expectedProductsData.elementAt(0).name),
      );
      expect(
        successResult.data.elementAt(0).image,
        equals(expectedProductsData.elementAt(0).image),
      );
      expect(
        successResult.data.elementAt(0).price,
        equals(expectedProductsData.elementAt(0).price),
      );
      expect(
        successResult.data.elementAt(1).id,
        equals(expectedProductsData.elementAt(1).id),
      );
      expect(
        successResult.data.elementAt(1).name,
        equals(expectedProductsData.elementAt(1).name),
      );
      expect(
        successResult.data.elementAt(1).image,
        equals(expectedProductsData.elementAt(1).image),
      );
      expect(
        successResult.data.elementAt(1).price,
        equals(expectedProductsData.elementAt(1).price),
      );
    },
  );
}

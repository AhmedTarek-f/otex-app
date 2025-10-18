import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:otex_app/core/result/api_result.dart';
import 'package:otex_app/data/data_source/home/local_data_source/home_local_data_source.dart';
import 'package:otex_app/data/repositories/home/home_repository_impl.dart';
import 'package:otex_app/domain/entities/category/category_entity.dart';
import 'package:otex_app/domain/entities/category_type/category_type_entity.dart';
import 'package:otex_app/domain/entities/product/product_entity.dart';

import 'home_repository_impl_test.mocks.dart';

@GenerateMocks([HomeLocalDataSource])
void main() async {
  TestWidgetsFlutterBinding.ensureInitialized();
  late final MockHomeLocalDataSource mockHomeLocalDataSource;
  late final HomeRepositoryImpl homeRepositoryImpl;
  late final List<CategoryEntity> expectedCategoriesData;
  late final List<CategoryTypeEntity> expectedCategoriesTypeData;
  late final List<ProductEntity> expectedProductsData;
  setUpAll(() async {
    mockHomeLocalDataSource = MockHomeLocalDataSource();

    homeRepositoryImpl = HomeRepositoryImpl(mockHomeLocalDataSource);
  });
  test(
    'when call fetchAllCategories it should be called successfully from HomeLocalDataSource and returns a list of CategoryEntity',
    () async {
      // Arrange

      expectedCategoriesData = const [
        CategoryEntity(id: 1, name: 'Flowers'),
        CategoryEntity(id: 2, name: 'Gifts'),
      ];
      provideDummy<Result<List<CategoryEntity>>>(
        Success(expectedCategoriesData),
      );
      when(
        mockHomeLocalDataSource.fetchAllCategories(),
      ).thenAnswer((_) async => Success(expectedCategoriesData));

      // Act
      final result = await homeRepositoryImpl.fetchAllCategories();

      // assert
      verify(mockHomeLocalDataSource.fetchAllCategories()).called(1);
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
    'when call fetchAllCategoriesType it should be called successfully from HomeLocalDataSource and returns a list of CategoryTypeEntity',
    () async {
      // Arrange

      expectedCategoriesTypeData = const [
        CategoryTypeEntity(
          id: 1,
          name: 'Luxury Bouquets',
          image: 'luxury bouquets image',
        ),
        CategoryTypeEntity(
          id: 2,
          name: 'Birthday Gifts',
          image: 'birthday gifts image',
        ),
      ];
      provideDummy<Result<List<CategoryTypeEntity>>>(
        Success(expectedCategoriesTypeData),
      );
      when(
        mockHomeLocalDataSource.fetchAllCategoriesType(),
      ).thenAnswer((_) async => Success(expectedCategoriesTypeData));

      // Act
      final result = await homeRepositoryImpl.fetchAllCategoriesType();

      // assert
      verify(mockHomeLocalDataSource.fetchAllCategoriesType()).called(1);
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
    'when call fetchAllProducts it should be called successfully from HomeLocalDataSource and returns a list of ProductEntity',
    () async {
      // Arrange
      expectedProductsData = const [
        ProductEntity(
          id: 1,
          name: 'Red Roses Bouquet',
          image: 'red roses image',
          offerPrice: '150',
          price: '200',
          soldUnits: 120.0,
        ),
        ProductEntity(
          id: 2,
          name: 'Tulip Arrangement',
          image: 'tulip arrangement image',
          offerPrice: '180',
          price: '250',
          soldUnits: 95.5,
        ),
      ];
      provideDummy<Result<List<ProductEntity>>>(Success(expectedProductsData));
      when(
        mockHomeLocalDataSource.fetchAllProducts(),
      ).thenAnswer((_) async => Success(expectedProductsData));

      // Act
      final result = await homeRepositoryImpl.fetchAllProducts();

      // assert
      verify(mockHomeLocalDataSource.fetchAllProducts()).called(1);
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

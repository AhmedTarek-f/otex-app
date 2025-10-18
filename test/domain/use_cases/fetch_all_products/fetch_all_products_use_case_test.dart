import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:otex_app/core/result/api_result.dart';
import 'package:otex_app/domain/entities/product/product_entity.dart';
import 'package:otex_app/domain/repositories/home/home_repository.dart';
import 'package:otex_app/domain/use_cases/fetch_all_products/fetch_all_products_use_case.dart';

import 'fetch_all_products_use_case_test.mocks.dart';

@GenerateMocks([HomeRepository])
void main() async {
  TestWidgetsFlutterBinding.ensureInitialized();
  late final MockHomeRepository mockHomeRepository;
  late final FetchAllProductsUseCase fetchAllProductsUseCase;

  late final List<ProductEntity> expectedProductsData;
  setUpAll(() async {
    mockHomeRepository = MockHomeRepository();

    fetchAllProductsUseCase = FetchAllProductsUseCase(mockHomeRepository);
  });

  test(
    'when call fetchAllProducts it should be called successfully from HomeRepository and returns a list of ProductEntity',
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
        mockHomeRepository.fetchAllProducts(),
      ).thenAnswer((_) async => Success(expectedProductsData));

      // Act
      final result = await fetchAllProductsUseCase.call();

      // assert
      verify(mockHomeRepository.fetchAllProducts()).called(1);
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

import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:otex_app/core/result/api_result.dart';
import 'package:otex_app/domain/entities/category_type/category_type_entity.dart';
import 'package:otex_app/domain/repositories/home/home_repository.dart';
import 'package:otex_app/domain/use_cases/fetch_all_categories_type/fetch_all_categories_type_use_case.dart';

import 'fetch_all_categories_type_use_case_test.mocks.dart';

@GenerateMocks([HomeRepository])
void main() async {
  TestWidgetsFlutterBinding.ensureInitialized();
  late final MockHomeRepository mockHomeRepository;
  late final FetchAllCategoriesTypeUseCase fetchAllCategoriesTypeUseCase;
  late final List<CategoryTypeEntity> expectedCategoriesTypeData;
  setUpAll(() async {
    mockHomeRepository = MockHomeRepository();

    fetchAllCategoriesTypeUseCase = FetchAllCategoriesTypeUseCase(
      mockHomeRepository,
    );
  });

  test(
    'when call fetchAllCategoriesType it should be called successfully from HomeRepository and returns a list of CategoryTypeEntity',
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
        mockHomeRepository.fetchAllCategoriesType(),
      ).thenAnswer((_) async => Success(expectedCategoriesTypeData));

      // Act
      final result = await fetchAllCategoriesTypeUseCase.call();

      // assert
      verify(mockHomeRepository.fetchAllCategoriesType()).called(1);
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
}

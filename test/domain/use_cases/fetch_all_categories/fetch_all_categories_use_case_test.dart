import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:otex_app/core/result/api_result.dart';
import 'package:otex_app/domain/entities/category/category_entity.dart';
import 'package:otex_app/domain/repositories/home/home_repository.dart';
import 'package:otex_app/domain/use_cases/fetch_all_categories/fetch_all_categories_use_case.dart';

import 'fetch_all_categories_use_case_test.mocks.dart';

@GenerateMocks([HomeRepository])
void main() async {
  TestWidgetsFlutterBinding.ensureInitialized();
  late final MockHomeRepository mockHomeRepository;
  late final FetchAllCategoriesUseCase fetchAllCategoriesUseCase;
  late final List<CategoryEntity> expectedCategoriesData;
  setUpAll(() async {
    mockHomeRepository = MockHomeRepository();

    fetchAllCategoriesUseCase = FetchAllCategoriesUseCase(mockHomeRepository);
  });
  test(
    'when call fetchAllCategories it should be called successfully from HomeRepository and returns a list of CategoryEntity',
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
        mockHomeRepository.fetchAllCategories(),
      ).thenAnswer((_) async => Success(expectedCategoriesData));

      // Act
      final result = await fetchAllCategoriesUseCase.call();

      // assert
      verify(mockHomeRepository.fetchAllCategories()).called(1);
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
}

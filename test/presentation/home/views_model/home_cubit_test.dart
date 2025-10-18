import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:otex_app/core/exceptions/response_exception.dart';
import 'package:otex_app/core/result/api_result.dart';
import 'package:otex_app/domain/entities/category/category_entity.dart';
import 'package:otex_app/domain/entities/category_type/category_type_entity.dart';
import 'package:otex_app/domain/entities/product/product_entity.dart';
import 'package:otex_app/domain/use_cases/fetch_all_categories/fetch_all_categories_use_case.dart';
import 'package:otex_app/domain/use_cases/fetch_all_categories_type/fetch_all_categories_type_use_case.dart';
import 'package:otex_app/domain/use_cases/fetch_all_products/fetch_all_products_use_case.dart';
import 'package:otex_app/presentation/home/views_model/home_cubit.dart';
import 'package:otex_app/presentation/home/views_model/home_intent.dart';
import 'package:otex_app/presentation/home/views_model/home_state.dart';

import 'home_cubit_test.mocks.dart';

@GenerateMocks([
  FetchAllCategoriesUseCase,
  FetchAllCategoriesTypeUseCase,
  FetchAllProductsUseCase,
])
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late final MockFetchAllCategoriesUseCase mockFetchAllCategoriesUseCase;
  late final MockFetchAllCategoriesTypeUseCase
  mockFetchAllCategoriesTypeUseCase;
  late final MockFetchAllProductsUseCase mockFetchAllProductsUseCase;
  late final List<CategoryEntity> expectedCategoriesData;
  late final List<CategoryTypeEntity> expectedCategoriesTypeData;
  late final List<ProductEntity> expectedProductsData;
  late final Failure<List<CategoryEntity>> expectedCategoriesFailureResult;
  late final Failure<List<CategoryTypeEntity>>
  expectedCategoriesTypeFailureResult;
  late final Failure<List<ProductEntity>> expectedProductsFailureResult;
  late HomeCubit cubit;

  setUpAll(() {
    mockFetchAllCategoriesUseCase = MockFetchAllCategoriesUseCase();
    mockFetchAllCategoriesTypeUseCase = MockFetchAllCategoriesTypeUseCase();
    mockFetchAllProductsUseCase = MockFetchAllProductsUseCase();
    expectedCategoriesData = const [
      CategoryEntity(id: 1, name: 'Flowers'),
      CategoryEntity(id: 2, name: 'Gifts'),
    ];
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
  });
  setUp(() {
    cubit = HomeCubit(
      mockFetchAllCategoriesUseCase,
      mockFetchAllCategoriesTypeUseCase,
      mockFetchAllProductsUseCase,
    );
  });

  group("Home cubit test", () {
    blocTest<HomeCubit, HomeState>(
      'emits [Loading, Success] when LoadHomeDataIntent succeeds',
      build: () {
        provideDummy<Result<List<CategoryEntity>>>(
          Success(expectedCategoriesData),
        );
        provideDummy<Result<List<CategoryTypeEntity>>>(
          Success(expectedCategoriesTypeData),
        );
        provideDummy<Result<List<ProductEntity>>>(
          Success(expectedProductsData),
        );
        when(
          mockFetchAllCategoriesUseCase.call(),
        ).thenAnswer((_) async => Success(expectedCategoriesData));
        when(
          mockFetchAllCategoriesTypeUseCase.call(),
        ).thenAnswer((_) async => Success(expectedCategoriesTypeData));
        when(
          mockFetchAllProductsUseCase.call(),
        ).thenAnswer((_) async => Success(expectedProductsData));
        return cubit;
      },
      act: (cubit) async => await cubit.doIntent(intent: LoadHomeDataIntent()),
      expect: () => [
        isA<HomeState>().having(
          (state) => state.categoriesStatus.isLoading,
          "Is Loading State",
          equals(true),
        ),
        isA<HomeState>()
            .having(
              (state) => state.categoriesStatus.isSuccess,
              "Is Success State",
              equals(true),
            )
            .having(
              (state) => state.categoriesStatus.data?.length,
              "Is having the categories length as expected",
              equals(expectedCategoriesData.length),
            )
            .having(
              (state) => state.categoriesStatus.data?.elementAt(0).id,
              "Is having the categories data as expected",
              equals(expectedCategoriesData.elementAt(0).id),
            )
            .having(
              (state) => state.categoriesStatus.data?.elementAt(0).name,
              "Is having the categories data as expected",
              equals(expectedCategoriesData.elementAt(0).name),
            )
            .having(
              (state) => state.categoriesStatus.data?.elementAt(1).id,
              "Is having the categories data as expected",
              equals(expectedCategoriesData.elementAt(1).id),
            )
            .having(
              (state) => state.categoriesStatus.data?.elementAt(1).name,
              "Is having the categories data as expected",
              equals(expectedCategoriesData.elementAt(1).name),
            ),

        isA<HomeState>().having(
          (state) => state.categoriesTypeStatus.isLoading,
          "Is Loading State",
          equals(true),
        ),
        isA<HomeState>()
            .having(
              (state) => state.categoriesTypeStatus.isSuccess,
              "Is Success State",
              equals(true),
            )
            .having(
              (state) => state.categoriesTypeStatus.data?.length,
              "Is having the categoriesType length as expected",
              equals(expectedCategoriesTypeData.length),
            )
            .having(
              (state) => state.categoriesTypeStatus.data?.elementAt(0).id,
              "Is having the categoriesType data as expected",
              equals(expectedCategoriesTypeData.elementAt(0).id),
            )
            .having(
              (state) => state.categoriesTypeStatus.data?.elementAt(0).name,
              "Is having the categoriesType data as expected",
              equals(expectedCategoriesTypeData.elementAt(0).name),
            )
            .having(
              (state) => state.categoriesTypeStatus.data?.elementAt(0).image,
              "Is having the categoriesType data as expected",
              equals(expectedCategoriesTypeData.elementAt(0).image),
            )
            .having(
              (state) => state.categoriesTypeStatus.data?.elementAt(1).id,
              "Is having the categoriesType data as expected",
              equals(expectedCategoriesTypeData.elementAt(1).id),
            )
            .having(
              (state) => state.categoriesTypeStatus.data?.elementAt(1).name,
              "Is having the categoriesType data as expected",
              equals(expectedCategoriesTypeData.elementAt(1).name),
            )
            .having(
              (state) => state.categoriesTypeStatus.data?.elementAt(1).image,
              "Is having the categoriesType data as expected",
              equals(expectedCategoriesTypeData.elementAt(1).image),
            ),

        isA<HomeState>().having(
          (state) => state.productsStatus.isLoading,
          "Is Loading State",
          equals(true),
        ),
        isA<HomeState>()
            .having(
              (state) => state.productsStatus.isSuccess,
              "Is Success State",
              equals(true),
            )
            .having(
              (state) => state.productsStatus.data?.length,
              "Is having the products length as expected",
              equals(expectedProductsData.length),
            )
            .having(
              (state) => state.productsStatus.data?.elementAt(0).id,
              "Is having the product data as expected",
              equals(expectedProductsData.elementAt(0).id),
            )
            .having(
              (state) => state.productsStatus.data?.elementAt(0).name,
              "Is having the product data as expected",
              equals(expectedProductsData.elementAt(0).name),
            )
            .having(
              (state) => state.productsStatus.data?.elementAt(0).image,
              "Is having the product data as expected",
              equals(expectedProductsData.elementAt(0).image),
            )
            .having(
              (state) => state.productsStatus.data?.elementAt(0).soldUnits,
              "Is having the product data as expected",
              equals(expectedProductsData.elementAt(0).soldUnits),
            )
            .having(
              (state) => state.productsStatus.data?.elementAt(1).id,
              "Is having the product data as expected",
              equals(expectedProductsData.elementAt(1).id),
            )
            .having(
              (state) => state.productsStatus.data?.elementAt(1).name,
              "Is having the product data as expected",
              equals(expectedProductsData.elementAt(1).name),
            )
            .having(
              (state) => state.productsStatus.data?.elementAt(1).image,
              "Is having the product data as expected",
              equals(expectedProductsData.elementAt(1).image),
            )
            .having(
              (state) => state.productsStatus.data?.elementAt(1).soldUnits,
              "Is having the product data as expected",
              equals(expectedProductsData.elementAt(1).soldUnits),
            ),
      ],
      verify: (_) {
        verify(mockFetchAllCategoriesUseCase.call()).called(1);
        verify(mockFetchAllCategoriesTypeUseCase.call()).called(1);
        verify(mockFetchAllProductsUseCase.call()).called(1);
      },
    );

    blocTest<HomeCubit, HomeState>(
      "emits [Loading, Failure] when LoadHomeDataIntent is Called",
      build: () {
        expectedCategoriesFailureResult = Failure<List<CategoryEntity>>(
          responseException: const ResponseException(
            message: "failed to load categories data",
          ),
        );
        expectedCategoriesTypeFailureResult = Failure<List<CategoryTypeEntity>>(
          responseException: const ResponseException(
            message: "failed to load categoriesType data",
          ),
        );
        expectedProductsFailureResult = Failure<List<ProductEntity>>(
          responseException: const ResponseException(
            message: "failed to load products data",
          ),
        );
        provideDummy<Result<List<CategoryEntity>>>(
          expectedCategoriesFailureResult,
        );
        provideDummy<Result<List<CategoryTypeEntity>>>(
          expectedCategoriesTypeFailureResult,
        );
        provideDummy<Result<List<ProductEntity>>>(
          expectedProductsFailureResult,
        );
        when(
          mockFetchAllCategoriesUseCase.call(),
        ).thenAnswer((_) async => expectedCategoriesFailureResult);
        when(
          mockFetchAllCategoriesTypeUseCase.call(),
        ).thenAnswer((_) async => expectedCategoriesTypeFailureResult);
        when(
          mockFetchAllProductsUseCase.call(),
        ).thenAnswer((_) async => expectedProductsFailureResult);
        return cubit;
      },
      act: (cubit) async => await cubit.doIntent(intent: LoadHomeDataIntent()),
      expect: () => [
        isA<HomeState>().having(
          (state) => state.categoriesStatus.isLoading,
          "Is Loading State",
          equals(true),
        ),
        isA<HomeState>()
            .having(
              (state) => state.categoriesStatus.isFailure,
              "Is Failure State",
              equals(true),
            )
            .having(
              (state) => state.categoriesStatus.error?.message,
              "Is having the categories failure message as expected",
              equals(expectedCategoriesFailureResult.responseException.message),
            ),
        isA<HomeState>().having(
          (state) => state.categoriesStatus.isInitial,
          "Is back to its initial state",
          equals(true),
        ),

        isA<HomeState>().having(
          (state) => state.categoriesTypeStatus.isLoading,
          "Is Loading State",
          equals(true),
        ),
        isA<HomeState>()
            .having(
              (state) => state.categoriesTypeStatus.isFailure,
              "Is Failure State",
              equals(true),
            )
            .having(
              (state) => state.categoriesTypeStatus.error?.message,
              "Is having the categoriesType failure message as expected",
              equals(
                expectedCategoriesTypeFailureResult.responseException.message,
              ),
            ),
        isA<HomeState>().having(
          (state) => state.categoriesTypeStatus.isInitial,
          "Is back to its initial state",
          equals(true),
        ),

        isA<HomeState>().having(
          (state) => state.productsStatus.isLoading,
          "Is Loading State",
          equals(true),
        ),
        isA<HomeState>()
            .having(
              (state) => state.productsStatus.isFailure,
              "Is Failure State",
              equals(true),
            )
            .having(
              (state) => state.productsStatus.error?.message,
              "Is having the products failure message as expected",
              equals(expectedProductsFailureResult.responseException.message),
            ),
        isA<HomeState>().having(
          (state) => state.productsStatus.isInitial,
          "Is back to its initial state",
          equals(true),
        ),
      ],
      verify: (_) {
        verify(mockFetchAllCategoriesUseCase.call()).called(1);
        verify(mockFetchAllCategoriesTypeUseCase.call()).called(1);
        verify(mockFetchAllProductsUseCase.call()).called(1);
      },
    );
  });
}

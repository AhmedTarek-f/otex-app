import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:otex_app/core/constants/app_images.dart';
import 'package:otex_app/core/constants/app_text.dart';
import 'package:otex_app/core/di/di.dart';
import 'package:otex_app/core/state_status/state_status.dart';
import 'package:otex_app/domain/entities/product/product_entity.dart';
import 'package:otex_app/presentation/home/views/widgets/product_item.dart';
import 'package:otex_app/presentation/home/views/widgets/products_sliver_grid.dart';
import 'package:otex_app/presentation/home/views/widgets/shimmer/products_grid_shimmer.dart';
import 'package:otex_app/presentation/home/views_model/home_cubit.dart';
import 'package:otex_app/presentation/home/views_model/home_intent.dart';
import 'package:otex_app/presentation/home/views_model/home_state.dart';

import 'products_sliver_grid_test.mocks.dart';

@GenerateMocks([HomeCubit])
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late MockHomeCubit mockHomeCubit;
  setUp(() {
    mockHomeCubit = MockHomeCubit();
    getIt.registerFactory<HomeCubit>(() => mockHomeCubit);
    provideDummy<HomeState>(const HomeState());
    when(mockHomeCubit.state).thenReturn(const HomeState());
    when(
      mockHomeCubit.stream,
    ).thenAnswer((_) => Stream.fromIterable([const HomeState()]));
  });

  // Arrange
  Widget prepareWidget() {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      builder: (context, child) {
        return MaterialApp(
          home: BlocProvider<HomeCubit>.value(
            value: mockHomeCubit..doIntent(intent: LoadHomeDataIntent()),
            child: const CustomScrollView(slivers: [ProductsSliverGrid()]),
          ),
        );
      },
    );
  }

  testWidgets("Verifying ProductsSliverGrid Widgets at Initial/Loading State", (
    tester,
  ) async {
    // Act
    await tester.pumpWidget(prepareWidget());
    // Assert
    expect(
      find.byWidgetPredicate(
        (widget) => widget is BlocBuilder<HomeCubit, HomeState>,
      ),
      findsOneWidget,
    );
    expect(find.byType(ProductsGridShimmer), findsOneWidget);
  });

  testWidgets(
    "Verifying ProductsSliverGrid Widgets at Success State With Data",
    (tester) async {
      // Arrange
      when(mockHomeCubit.state).thenReturn(
        const HomeState(
          productsStatus: StateStatus.success(<ProductEntity>[
            ProductEntity(
              id: 0,
              name: "jacket",
              image: AppImages.product1,
              price: "300",
              offerPrice: "200",
              soldUnits: 200,
            ),
          ]),
        ),
      );
      when(mockHomeCubit.stream).thenAnswer(
        (_) => Stream.fromIterable([
          const HomeState(
            productsStatus: StateStatus.success(<ProductEntity>[
              ProductEntity(
                id: 0,
                name: "jacket",
                image: AppImages.product1,
                price: "300",
                offerPrice: "200",
                soldUnits: 200,
              ),
            ]),
          ),
        ]),
      );
      // Act
      await tester.pumpWidget(prepareWidget());
      // Assert
      expect(find.byType(SliverGrid), findsOneWidget);
      expect(find.byType(ProductItem), findsAny);
    },
  );

  testWidgets(
    "Verifying ProductsSliverGrid Widgets at Success State With No Data ",
    (tester) async {
      // Arrange
      when(
        mockHomeCubit.state,
      ).thenReturn(const HomeState(productsStatus: StateStatus.success([])));
      when(mockHomeCubit.stream).thenAnswer(
        (_) => Stream.fromIterable([
          const HomeState(productsStatus: StateStatus.success([])),
        ]),
      );
      // Act
      await tester.pumpWidget(prepareWidget());
      // Assert
      expect(
        find.byWidgetPredicate(
          (widget) => widget is SliverToBoxAdapter && widget.child is RSizedBox,
        ),
        findsOneWidget,
      );
      expect(find.byType(RSizedBox), findsOneWidget);
      expect(find.byType(Center), findsOneWidget);
      expect(find.byType(Text), findsOneWidget);
      expect(find.text(AppText.emptyProductsMessage), findsOneWidget);
    },
  );

  tearDown(() {
    getIt.reset();
  });
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:otex_app/core/constants/app_text.dart';
import 'package:otex_app/core/di/di.dart';
import 'package:otex_app/core/state_status/state_status.dart';
import 'package:otex_app/domain/entities/category/category_entity.dart';
import 'package:otex_app/presentation/home/views/widgets/category_list.dart';
import 'package:otex_app/presentation/home/views/widgets/shimmer/categories_list_shimmer.dart';
import 'package:otex_app/presentation/home/views_model/home_cubit.dart';
import 'package:otex_app/presentation/home/views_model/home_intent.dart';
import 'package:otex_app/presentation/home/views_model/home_state.dart';

import 'category_list_test.mocks.dart';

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
            child: const CategoryList(),
          ),
        );
      },
    );
  }

  testWidgets("Verifying CategoryList Widgets at Initial/Loading State", (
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
    expect(find.byType(CategoriesListShimmer), findsOneWidget);
  });

  testWidgets("Verifying CategoryList Widgets at Success State With Data", (
    tester,
  ) async {
    // Arrange
    when(mockHomeCubit.state).thenReturn(
      const HomeState(
        categoriesStatus: StateStatus.success(<CategoryEntity>[
          CategoryEntity(id: 0, name: "Clothes"),
        ]),
      ),
    );
    when(mockHomeCubit.stream).thenAnswer(
      (_) => Stream.fromIterable([
        const HomeState(
          categoriesStatus: StateStatus.success(<CategoryEntity>[
            CategoryEntity(id: 0, name: "Clothes"),
          ]),
        ),
      ]),
    );
    // Act
    await tester.pumpWidget(prepareWidget());
    // Assert
    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is RSizedBox &&
            widget.height == 41 &&
            widget.child is ListView,
      ),
      findsOneWidget,
    );
    expect(find.byType(ListView), findsOneWidget);
  });

  testWidgets("Verifying CategoryList Widgets at Success State With No Data ", (
    tester,
  ) async {
    // Arrange
    when(
      mockHomeCubit.state,
    ).thenReturn(const HomeState(categoriesStatus: StateStatus.success([])));
    when(mockHomeCubit.stream).thenAnswer(
      (_) => Stream.fromIterable([
        const HomeState(categoriesStatus: StateStatus.success([])),
      ]),
    );
    // Act
    await tester.pumpWidget(prepareWidget());
    // Assert
    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is RSizedBox &&
            widget.height == 41 &&
            widget.child is Center,
      ),
      findsOneWidget,
    );
    expect(find.text(AppText.emptyCategoriesMessage), findsOneWidget);
  });

  tearDown(() {
    getIt.reset();
  });
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:otex_app/core/di/di.dart';
import 'package:otex_app/presentation/home/views/widgets/category_list.dart';
import 'package:otex_app/presentation/home/views/widgets/category_type_list.dart';
import 'package:otex_app/presentation/home/views/widgets/free_shipping_row.dart';
import 'package:otex_app/presentation/home/views/widgets/home_app_bar.dart';
import 'package:otex_app/presentation/home/views/widgets/home_view_body.dart';
import 'package:otex_app/presentation/home/views/widgets/products_sliver_grid.dart';
import 'package:otex_app/presentation/home/views_model/home_cubit.dart';
import 'package:otex_app/presentation/home/views_model/home_intent.dart';
import 'package:otex_app/presentation/home/views_model/home_state.dart';

import 'home_view_body_test.mocks.dart';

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
            child: const HomeViewBody(),
          ),
        );
      },
    );
  }

  testWidgets("Verifying HomeViewBody Widgets", (tester) async {
    // Act
    await tester.pumpWidget(prepareWidget());
    // Assert
    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is BlocListener<HomeCubit, HomeState> &&
            widget.child is CustomScrollView,
      ),
      findsOneWidget,
    );
    expect(find.byType(CustomScrollView), findsOneWidget);
    expect(
      find.byWidgetPredicate(
        (widget) => widget is SliverToBoxAdapter && widget.child is RPadding,
      ),
      findsOneWidget,
    );
    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is Column &&
            widget.children.first is RSizedBox &&
            widget.children.length == 9,
      ),
      findsOneWidget,
    );
    expect(
      find.byWidgetPredicate(
        (widget) => widget is RSizedBox && widget.height == 45,
      ),
      findsOneWidget,
    );
    expect(find.byType(HomeAppBar), findsOneWidget);
    expect(find.byType(CategoryList), findsOneWidget);
    expect(find.byType(CategoryTypeList), findsOneWidget);
    expect(find.byType(FreeShippingRow), findsOneWidget);
    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is SliverPadding && widget.child is ProductsSliverGrid,
      ),
      findsOneWidget,
    );
    expect(find.byType(ProductsSliverGrid), findsOneWidget);
  });
}

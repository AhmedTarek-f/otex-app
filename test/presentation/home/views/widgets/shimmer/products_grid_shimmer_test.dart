import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otex_app/presentation/home/views/widgets/shimmer/products_grid_shimmer.dart';
import 'package:otex_app/utils/common_widgets/shimmer_effect.dart';

void main() {
  // Arrange
  Widget prepareWidget() {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      builder: (context, child) {
        return const MaterialApp(
          home: CustomScrollView(slivers: [ProductsGridShimmer()]),
        );
      },
    );
  }

  testWidgets("Verifying ProductsGridShimmer Widgets", (tester) async {
    // Act
    await tester.pumpWidget(prepareWidget());
    // Assert
    expect(find.byType(SliverGrid), findsOneWidget);
    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is ShimmerEffect &&
            widget.width == 150.w &&
            widget.height == 360.h &&
            widget.radius == 4.r,
      ),
      findsAny,
    );
  });
}

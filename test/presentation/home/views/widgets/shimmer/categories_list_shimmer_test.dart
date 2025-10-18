import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otex_app/presentation/home/views/widgets/shimmer/categories_list_shimmer.dart';
import 'package:otex_app/utils/common_widgets/shimmer_effect.dart';

void main() {
  // Arrange
  Widget prepareWidget() {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      builder: (context, child) {
        return const MaterialApp(home: CategoriesListShimmer());
      },
    );
  }

  testWidgets("Verifying CategoriesListShimmer Widgets", (tester) async {
    // Act
    await tester.pumpWidget(prepareWidget());
    // Assert
    expect(find.byType(RSizedBox), findsAny);
    expect(find.byType(ListView), findsOneWidget);
    expect(find.byType(Container), findsAny);
    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is ShimmerEffect &&
            widget.width == 90.r &&
            widget.height == 41.r &&
            widget.radius == 4.r,
      ),
      findsAny,
    );
  });
}

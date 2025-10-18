import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otex_app/core/constants/app_images.dart';
import 'package:otex_app/domain/entities/product/product_entity.dart';
import 'package:otex_app/presentation/home/views/widgets/product_item.dart';

void main() {
  // Arrange
  Widget prepareWidget() {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      builder: (context, child) {
        return const MaterialApp(
          home: ProductItem(
            productData: ProductEntity(
              id: 1,
              name: "Red Roses Bouquet",
              image: AppImages.product1,
              offerPrice: "150",
              price: "200",
              soldUnits: 120.0,
            ),
          ),
        );
      },
    );
  }

  testWidgets("Verifying ProductItem Widgets", (tester) async {
    // Act
    await tester.pumpWidget(prepareWidget());
    // Assert
    expect(
      find.byWidgetPredicate(
        (widget) => widget is Container && widget.child is Column,
      ),
      findsOneWidget,
    );
    expect(
      find.byWidgetPredicate(
        (widget) => widget is Container && widget.child is SvgPicture,
      ),
      findsNWidgets(3),
    );
    expect(find.byType(Column), findsNWidgets(2));
    expect(find.byType(Image), findsNWidgets(2));
    expect(find.byType(RSizedBox), findsNWidgets(6));
    expect(
      find.byWidgetPredicate(
        (widget) => widget is Row && widget.children.first is Expanded,
      ),
      findsNWidgets(3),
    );
    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is Row &&
            widget.children.first is Flexible &&
            widget.children.length == 2 &&
            widget.children.last is Flexible,
      ),
      findsNWidgets(1),
    );
    expect(
      find.byWidgetPredicate(
        (widget) => widget is Row && widget.children.first is SvgPicture,
      ),
      findsNWidgets(1),
    );
    expect(
      find.byWidgetPredicate(
        (widget) => widget is Row && widget.children.first is Container,
      ),
      findsNWidgets(1),
    );
    expect(find.byType(Expanded), findsNWidgets(3));
    expect(find.byType(Flexible), findsNWidgets(3));
    expect(find.byType(Text), findsNWidgets(4));
    expect(find.byType(SvgPicture), findsNWidgets(6));
    expect(find.byType(Stack), findsNWidgets(1));
    expect(find.byType(PositionedDirectional), findsNWidgets(1));
  });
}

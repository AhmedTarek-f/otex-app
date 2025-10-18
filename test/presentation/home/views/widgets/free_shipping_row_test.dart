import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otex_app/core/constants/app_text.dart';
import 'package:otex_app/presentation/home/views/widgets/free_shipping_row.dart';

void main() {
  // Arrange
  Widget prepareWidget() {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      builder: (context, child) {
        return const MaterialApp(home: FreeShippingRow());
      },
    );
  }

  testWidgets("Verifying FreeShippingRow Widgets", (tester) async {
    // Act
    await tester.pumpWidget(prepareWidget());
    // Assert
    expect(find.byType(Container), findsOneWidget);
    expect(find.byType(Row), findsNWidgets(2));
    expect(find.byType(Expanded), findsNWidgets(2));
    expect(find.byType(SvgPicture), findsOneWidget);
    expect(find.byType(RSizedBox), findsNWidgets(2));
    expect(find.byType(Flexible), findsOneWidget);
    expect(
      find.byWidgetPredicate(
        (widget) => widget is FittedBox && widget.fit == BoxFit.scaleDown,
      ),
      findsNWidgets(2),
    );
    expect(find.byType(Text), findsNWidgets(2));
    expect(find.text(AppText.freeShipping), findsOneWidget);
    expect(find.text(AppText.forAnyOffer), findsOneWidget);
  });
}

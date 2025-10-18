import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otex_app/core/constants/app_text.dart';
import 'package:otex_app/presentation/home/views/widgets/home_app_bar.dart';

void main() {
  // Arrange
  Widget prepareWidget() {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      builder: (context, child) {
        return const MaterialApp(home: HomeAppBar());
      },
    );
  }

  testWidgets("Verifying HomeAppBar Widgets", (tester) async {
    // Act
    await tester.pumpWidget(prepareWidget());
    // Assert
    expect(find.byType(Row), findsNWidgets(2));
    expect(find.byType(Expanded), findsNWidgets(2));
    expect(find.byType(FittedBox), findsNWidgets(2));
    expect(find.byType(Text), findsNWidgets(2));
    expect(find.byType(RSizedBox), findsNWidgets(2));
    expect(find.text(AppText.exploreOffers), findsOneWidget);
    expect(find.text(AppText.all), findsOneWidget);
    expect(find.byType(Icon), findsOneWidget);
  });
}

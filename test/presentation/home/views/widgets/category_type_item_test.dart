import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otex_app/core/constants/app_images.dart';
import 'package:otex_app/domain/entities/category_type/category_type_entity.dart';
import 'package:otex_app/presentation/home/views/widgets/category_type_item.dart';

void main() {
  // Arrange
  Widget prepareWidget() {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      builder: (context, child) {
        return const MaterialApp(
          home: CategoryTypeItem(
            categoryTypeData: CategoryTypeEntity(
              id: 0,
              name: "name",
              image: AppImages.category1,
            ),
          ),
        );
      },
    );
  }

  testWidgets("Verifying CategoryTypeItem Widgets", (tester) async {
    // Act
    await tester.pumpWidget(prepareWidget());
    // Assert
    expect(find.byType(Column), findsOneWidget);
    expect(find.byType(Container), findsOneWidget);
    expect(find.byType(Center), findsOneWidget);
    expect(find.byType(Image), findsOneWidget);
    expect(find.byType(RSizedBox), findsOneWidget);
    expect(find.byType(Text), findsOneWidget);
  });
}

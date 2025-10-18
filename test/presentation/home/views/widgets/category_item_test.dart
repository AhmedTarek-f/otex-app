import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otex_app/domain/entities/category/category_entity.dart';
import 'package:otex_app/presentation/home/views/widgets/category_item.dart';

void main() {
  // Arrange
  Widget prepareWidget() {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      builder: (context, child) {
        return const MaterialApp(
          home: CategoryItem(
            isSelected: false,
            categoryData: CategoryEntity(id: 0, name: "name"),
          ),
        );
      },
    );
  }

  testWidgets("Verifying CategoryItem Widgets", (tester) async {
    // Act
    await tester.pumpWidget(prepareWidget());
    // Assert
    expect(find.byType(Container), findsNWidgets(1));
    expect(find.byType(Text), findsNWidgets(1));
  });
}

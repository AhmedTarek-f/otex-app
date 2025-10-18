import 'package:flutter_test/flutter_test.dart';
import 'package:otex_app/core/constants/const_keys.dart';
import 'package:otex_app/data/models/category/category_model.dart';
import 'package:otex_app/domain/entities/category/category_entity.dart';

void main() {
  group('CategoryModel Tests', () {
    test(
      'when call toCategoryEntity it should return CategoryEntity with correct values',
      () {
        // Arrange
        const CategoryModel categoryModel = CategoryModel(
          id: 1,
          name: 'Electronics',
        );

        // Act
        final CategoryEntity actualResult = categoryModel.toCategoryEntity();

        // Assert
        expect(actualResult.id, equals(categoryModel.id));
        expect(actualResult.name, equals(categoryModel.name));
      },
    );

    test(
      'when call fromJson with valid map it should return correct CategoryModel',
      () {
        // Arrange
        final Map<String, dynamic> json = {
          ConstKeys.categoryIdColumn: 2,
          ConstKeys.categoryNameColumn: 'Clothing',
        };

        // Act
        final CategoryModel actualResult = CategoryModel.fromJson(json);

        // Assert
        expect(actualResult.id, equals(json[ConstKeys.categoryIdColumn]));
        expect(actualResult.name, equals(json[ConstKeys.categoryNameColumn]));
      },
    );
  });
}

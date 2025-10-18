import 'package:flutter_test/flutter_test.dart';
import 'package:otex_app/core/constants/const_keys.dart';
import 'package:otex_app/data/models/category_type/category_type_model.dart';
import 'package:otex_app/domain/entities/category_type/category_type_entity.dart';

void main() {
  group("test toCategoryTypeEntity", () {
    test(
      "when call toCategoryTypeEntity with null-like values it should return CategoryTypeEntity with same values",
      () {
        // Arrange
        final CategoryTypeModel categoryTypeModel = const CategoryTypeModel(
          id: 0,
          name: '',
          image: '',
        );

        // Act
        final CategoryTypeEntity actualResult = categoryTypeModel
            .toCategoryTypeEntity();

        // Assert
        expect(actualResult.id, equals(categoryTypeModel.id));
        expect(actualResult.name, equals(categoryTypeModel.name));
        expect(actualResult.image, equals(categoryTypeModel.image));
      },
    );

    test(
      "when call toCategoryTypeEntity with valid values it should return CategoryTypeEntity with correct values",
      () {
        // Arrange
        final CategoryTypeModel categoryTypeModel = const CategoryTypeModel(
          id: 1,
          name: "Flower Bouquets",
          image: "https://example.com/bouquet.png",
        );

        // Act
        final CategoryTypeEntity actualResult = categoryTypeModel
            .toCategoryTypeEntity();

        // Assert
        expect(actualResult.id, equals(categoryTypeModel.id));
        expect(actualResult.name, equals(categoryTypeModel.name));
        expect(actualResult.image, equals(categoryTypeModel.image));
      },
    );
  });

  group("test fromJson", () {
    test(
      "when call fromJson with valid map it should return correct CategoryTypeModel",
      () {
        // Arrange
        final Map<String, dynamic> json = {
          ConstKeys.categoryTypeIdColumn: 2,
          ConstKeys.categoryTypeNameColumn: "Gift Boxes",
          ConstKeys.categoryTypeImageColumn: "https://example.com/gift.png",
        };

        // Act
        final CategoryTypeModel actualResult = CategoryTypeModel.fromJson(json);

        // Assert
        expect(actualResult.id, equals(json[ConstKeys.categoryTypeIdColumn]));
        expect(
          actualResult.name,
          equals(json[ConstKeys.categoryTypeNameColumn]),
        );
        expect(
          actualResult.image,
          equals(json[ConstKeys.categoryTypeImageColumn]),
        );
      },
    );
  });
}

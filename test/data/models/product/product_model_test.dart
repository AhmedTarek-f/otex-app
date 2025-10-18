import 'package:flutter_test/flutter_test.dart';
import 'package:otex_app/core/constants/const_keys.dart';
import 'package:otex_app/data/models/product/product_model.dart';
import 'package:otex_app/domain/entities/product/product_entity.dart';

void main() {
  group("ProductModel Tests", () {
    test(
      "when calling toProductEntity it should return ProductEntity with identical values",
      () {
        // Arrange
        const productModel = ProductModel(
          id: 1,
          name: "Red Roses Bouquet",
          image: "red roses image",
          offerPrice: "150",
          price: "200",
          soldUnits: 120.0,
        );

        // Act
        final result = productModel.toProductEntity();

        // Assert
        expect(result, isA<ProductEntity>());
        expect(result.id, equals(productModel.id));
        expect(result.name, equals(productModel.name));
        expect(result.image, equals(productModel.image));
        expect(result.offerPrice, equals(productModel.offerPrice));
        expect(result.price, equals(productModel.price));
        expect(result.soldUnits, equals(productModel.soldUnits));
      },
    );

    test(
      "when calling fromJson it should correctly parse a valid JSON map into ProductModel",
      () {
        // Arrange
        final json = {
          ConstKeys.productIdColumn: 2,
          ConstKeys.productNameColumn: "Tulip Arrangement",
          ConstKeys.productImageColumn: "tulip arrangement image",
          ConstKeys.productOfferPriceColumn: "180",
          ConstKeys.productPriceColumn: "250",
          ConstKeys.productSoldUnitsColumn: 95.5,
        };

        // Act
        final result = ProductModel.fromJson(json);

        // Assert
        expect(result, isA<ProductModel>());
        expect(result.id, equals(json[ConstKeys.productIdColumn]));
        expect(result.name, equals(json[ConstKeys.productNameColumn]));
        expect(result.image, equals(json[ConstKeys.productImageColumn]));
        expect(
          result.offerPrice,
          equals(json[ConstKeys.productOfferPriceColumn]),
        );
        expect(result.price, equals(json[ConstKeys.productPriceColumn]));
        expect(
          result.soldUnits,
          equals(json[ConstKeys.productSoldUnitsColumn]),
        );
      },
    );
  });
}

import 'package:otex_app/core/constants/const_keys.dart';
import 'package:otex_app/domain/entities/product/product_entity.dart';

final class ProductModel {
  final int id;
  final String name;
  final String image;
  final String offerPrice;
  final String price;
  final double soldUnits;

  const ProductModel({
    required this.id,
    required this.name,
    required this.image,
    required this.offerPrice,
    required this.price,
    required this.soldUnits,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json[ConstKeys.productIdColumn],
      name: json[ConstKeys.productNameColumn],
      image: json[ConstKeys.productImageColumn],
      offerPrice: json[ConstKeys.productOfferPriceColumn],
      price: json[ConstKeys.productPriceColumn],
      soldUnits: json[ConstKeys.productSoldUnitsColumn],
    );
  }

  ProductEntity toProductEntity() {
    return ProductEntity(
      id: id,
      name: name,
      image: image,
      offerPrice: offerPrice,
      price: price,
      soldUnits: soldUnits,
    );
  }
}

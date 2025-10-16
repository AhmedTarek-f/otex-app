import 'package:equatable/equatable.dart';

final class ProductEntity extends Equatable {
  final int id;
  final String name;
  final String image;
  final String offerPrice;
  final String price;
  final double soldUnits;

  const ProductEntity({
    required this.id,
    required this.name,
    required this.image,
    required this.offerPrice,
    required this.price,
    required this.soldUnits,
  });

  @override
  List<Object?> get props => [id, name, image, offerPrice, price, soldUnits];
}

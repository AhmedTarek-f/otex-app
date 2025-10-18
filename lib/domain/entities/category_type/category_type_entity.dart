import 'package:equatable/equatable.dart';

final class CategoryTypeEntity extends Equatable {
  final int id;
  final String name;
  final String image;

  const CategoryTypeEntity({
    required this.id,
    required this.name,
    required this.image,
  });

  @override
  List<Object?> get props => [id, name, image];
}

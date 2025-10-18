import 'package:otex_app/core/constants/const_keys.dart';
import 'package:otex_app/domain/entities/category_type/category_type_entity.dart';

final class CategoryTypeModel {
  final int id;
  final String name;
  final String image;

  const CategoryTypeModel({
    required this.id,
    required this.name,
    required this.image,
  });

  factory CategoryTypeModel.fromJson(Map<String, dynamic> json) {
    return CategoryTypeModel(
      id: json[ConstKeys.categoryTypeIdColumn],
      name: json[ConstKeys.categoryTypeNameColumn],
      image: json[ConstKeys.categoryTypeImageColumn],
    );
  }

  CategoryTypeEntity toCategoryTypeEntity() {
    return CategoryTypeEntity(id: id, name: name, image: image);
  }
}

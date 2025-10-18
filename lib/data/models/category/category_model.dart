import 'package:otex_app/core/constants/const_keys.dart';
import 'package:otex_app/domain/entities/category/category_entity.dart';

final class CategoryModel {
  final int id;
  final String name;

  const CategoryModel({required this.id, required this.name});

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json[ConstKeys.categoryIdColumn],
      name: json[ConstKeys.categoryNameColumn],
    );
  }

  CategoryEntity toCategoryEntity() {
    return CategoryEntity(id: id, name: name);
  }
}

import 'package:equatable/equatable.dart';
import 'package:otex_app/core/state_status/state_status.dart';
import 'package:otex_app/domain/entities/category/category_entity.dart';
import 'package:otex_app/domain/entities/category_type/category_type_entity.dart';
import 'package:otex_app/domain/entities/product/product_entity.dart';

final class HomeState extends Equatable {
  final StateStatus<List<CategoryEntity>> categoriesStatus;
  final StateStatus<List<CategoryTypeEntity>> categoriesTypeStatus;
  final StateStatus<List<ProductEntity>> productsStatus;
  const HomeState({
    this.categoriesStatus = const StateStatus.initial(),
    this.categoriesTypeStatus = const StateStatus.initial(),
    this.productsStatus = const StateStatus.initial(),
  });
  HomeState copyWith({
    StateStatus<List<CategoryEntity>>? categoriesStatus,
    StateStatus<List<CategoryTypeEntity>>? categoriesTypeStatus,
    StateStatus<List<ProductEntity>>? productsStatus,
  }) {
    return HomeState(
      categoriesStatus: categoriesStatus ?? this.categoriesStatus,
      categoriesTypeStatus: categoriesTypeStatus ?? this.categoriesTypeStatus,
      productsStatus: productsStatus ?? this.productsStatus,
    );
  }

  @override
  List<Object?> get props => [
    categoriesStatus,
    categoriesTypeStatus,
    productsStatus,
  ];
}

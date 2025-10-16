import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:otex_app/core/result/api_result.dart';
import 'package:otex_app/core/state_status/state_status.dart';
import 'package:otex_app/domain/entities/category/category_entity.dart';
import 'package:otex_app/domain/entities/category_type/category_type_entity.dart';
import 'package:otex_app/domain/entities/product/product_entity.dart';
import 'package:otex_app/domain/use_cases/fetch_all_categories/fetch_all_categories_use_case.dart';
import 'package:otex_app/domain/use_cases/fetch_all_categories_type/fetch_all_categories_type_use_case.dart';
import 'package:otex_app/domain/use_cases/fetch_all_products/fetch_all_products_use_case.dart';
import 'package:otex_app/presentation/home/views_model/home_intent.dart';
import 'package:otex_app/presentation/home/views_model/home_state.dart';

@injectable
class HomeCubit extends Cubit<HomeState> {
  final FetchAllCategoriesUseCase _fetchAllCategoriesUseCase;
  final FetchAllCategoriesTypeUseCase _fetchAllCategoriesTypeUseCase;
  final FetchAllProductsUseCase _fetchAllProductsUseCase;
  HomeCubit(
    this._fetchAllCategoriesUseCase,
    this._fetchAllCategoriesTypeUseCase,
    this._fetchAllProductsUseCase,
  ) : super(const HomeState());

  Future<void> doIntent({required HomeIntent intent}) async {
    switch (intent) {
      case LoadHomeDataIntent():
        await _onInit();
        break;
    }
  }

  Future<void> _onInit() async {
    await _fetchAllCategories();
    await _fetchAllCategoriesType();
    await _fetchAllProducts();
  }

  Future<void> _fetchAllCategories() async {
    emit(state.copyWith(categoriesStatus: const StateStatus.loading()));
    final result = await _fetchAllCategoriesUseCase.call();
    if (isClosed) return;
    switch (result) {
      case Success<List<CategoryEntity>>():
        emit(
          state.copyWith(categoriesStatus: StateStatus.success(result.data)),
        );
        break;
      case Failure<List<CategoryEntity>>():
        emit(
          state.copyWith(
            categoriesStatus: StateStatus.failure(result.responseException),
          ),
        );
        emit(state.copyWith(categoriesStatus: const StateStatus.initial()));
        break;
    }
  }

  Future<void> _fetchAllCategoriesType() async {
    emit(state.copyWith(categoriesTypeStatus: const StateStatus.loading()));
    final result = await _fetchAllCategoriesTypeUseCase.call();
    if (isClosed) return;
    switch (result) {
      case Success<List<CategoryTypeEntity>>():
        emit(
          state.copyWith(
            categoriesTypeStatus: StateStatus.success(result.data),
          ),
        );
        break;
      case Failure<List<CategoryTypeEntity>>():
        emit(
          state.copyWith(
            categoriesTypeStatus: StateStatus.failure(result.responseException),
          ),
        );
        emit(state.copyWith(categoriesTypeStatus: const StateStatus.initial()));
        break;
    }
  }

  Future<void> _fetchAllProducts() async {
    emit(state.copyWith(productsStatus: const StateStatus.loading()));
    final result = await _fetchAllProductsUseCase.call();
    if (isClosed) return;
    switch (result) {
      case Success<List<ProductEntity>>():
        emit(state.copyWith(productsStatus: StateStatus.success(result.data)));
        break;
      case Failure<List<ProductEntity>>():
        emit(
          state.copyWith(
            productsStatus: StateStatus.failure(result.responseException),
          ),
        );
        emit(state.copyWith(productsStatus: const StateStatus.initial()));
        break;
    }
  }
}

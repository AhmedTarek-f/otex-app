import 'package:injectable/injectable.dart';
import 'package:otex_app/core/result/api_result.dart';
import 'package:otex_app/domain/entities/product/product_entity.dart';
import 'package:otex_app/domain/repositories/home/home_repository.dart';

@injectable
class FetchAllProductsUseCase {
  final HomeRepository _homeRepository;
  const FetchAllProductsUseCase(this._homeRepository);
  Future<Result<List<ProductEntity>>> call() async {
    return await _homeRepository.fetchAllProducts();
  }
}

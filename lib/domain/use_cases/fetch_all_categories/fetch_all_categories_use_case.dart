import 'package:injectable/injectable.dart';
import 'package:otex_app/core/result/api_result.dart';
import 'package:otex_app/domain/entities/category/category_entity.dart';
import 'package:otex_app/domain/repositories/home/home_repository.dart';

@injectable
class FetchAllCategoriesUseCase {
  final HomeRepository _homeRepository;
  const FetchAllCategoriesUseCase(this._homeRepository);
  Future<Result<List<CategoryEntity>>> call() async {
    return await _homeRepository.fetchAllCategories();
  }
}

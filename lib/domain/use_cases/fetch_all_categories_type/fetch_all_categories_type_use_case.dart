import 'package:injectable/injectable.dart';
import 'package:otex_app/core/result/api_result.dart';
import 'package:otex_app/domain/entities/category_type/category_type_entity.dart';
import 'package:otex_app/domain/repositories/home/home_repository.dart';

@injectable
class FetchAllCategoriesTypeUseCase {
  final HomeRepository _homeRepository;
  const FetchAllCategoriesTypeUseCase(this._homeRepository);
  Future<Result<List<CategoryTypeEntity>>> call() async {
    return await _homeRepository.fetchAllCategoriesType();
  }
}

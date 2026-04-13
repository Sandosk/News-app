import 'package:injectable/injectable.dart';
import 'package:news_app/core/features/home/data/api/model/result_api.dart';
import 'package:news_app/core/features/home/domain/entities/news_entity.dart';
import 'package:news_app/core/features/home/domain/repo/home_repo.dart';

@injectable
class GetNewsUseCase {
  GetNewsUseCase(this._repo);
  final HomeRepo _repo;
  Future<ResultApi<NewsEntity>> call() => _repo.everything();
}

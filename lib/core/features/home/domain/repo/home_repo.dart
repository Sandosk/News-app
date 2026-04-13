import 'package:news_app/core/features/home/data/api/model/result_api.dart';
import 'package:news_app/core/features/home/domain/entities/news_entity.dart';

abstract interface class HomeRepo {
  Future<ResultApi<NewsEntity>> everything();
}

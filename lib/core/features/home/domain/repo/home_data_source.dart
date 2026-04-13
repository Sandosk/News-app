import 'package:news_app/core/features/home/data/api/model/result_api.dart';
import 'package:news_app/core/features/home/domain/entities/news_entity.dart';

abstract interface class HomeDataSource {
  Future<ResultApi<NewsEntity>> everything();
}

/// we just takes the abstract classes from repo
/// we change the data Type from news repo to news entity
/// Domain just depent on itself

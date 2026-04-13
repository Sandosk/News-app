import 'package:injectable/injectable.dart';
import 'package:news_app/core/features/home/data/api/model/result_api.dart';
import 'package:news_app/core/features/home/domain/entities/news_entity.dart';
import 'package:news_app/core/features/home/domain/repo/home_data_source.dart';
import 'package:news_app/core/features/home/domain/repo/home_repo.dart';

@Injectable(as: HomeRepo)
class HomeRepoImp implements HomeRepo {
  HomeRepoImp(this._dataSource);
  final HomeDataSource _dataSource;

  @override
  Future<ResultApi<NewsEntity>> everything() async =>
      await _dataSource.everything();
}

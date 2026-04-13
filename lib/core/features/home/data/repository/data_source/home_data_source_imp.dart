import 'package:injectable/injectable.dart';
import 'package:news_app/core/features/home/data/api/model/result_api.dart';
import 'package:news_app/core/features/home/data/models/news_model.dart';
import 'package:news_app/core/features/home/domain/entities/news_entity.dart';
import 'package:news_app/core/features/home/domain/repo/home_data_source.dart';
import 'package:news_app/core/features/home/data/api/home_api.dart';

@Injectable(as: HomeDataSource)
class HomeRemoteDataSourceImp implements HomeDataSource {
  HomeRemoteDataSourceImp(this._api);
  final HomeApi _api;

  @override
  Future<ResultApi<NewsEntity>> everything() async {
    final result = await _api.everything();
    switch (result) {
      case SuccsessAPI<NewsDto>():
        final dtoResult = result.data!;
        final entityResult = dtoResult.toEntity();
        return SuccsessAPI<NewsEntity>(entityResult);
      case ErrorAPI<NewsDto>():
        return ErrorAPI<NewsEntity>(result.messageError);
    }
  }
}

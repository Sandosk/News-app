import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:news_app/core/features/home/domain/entities/news_entity.dart';
import 'package:news_app/core/features/home/domain/use_case/get_news_use_case.dart';
import 'package:news_app/core/features/home/presentation/view_model/cubit/home_state.dart';
import 'package:news_app/core/features/home/data/api/model/result_api.dart';

// ****ممنوع تبعت ال context هنا****
///MVI (Model view Intent)
///يعنى الموديل بينوى يعمل حاجة
///have a main function in the  class (Intent) and this the only function that I can call from this class
///and the rest of functions will be Private بتخدم عليها بس

@Injectable()
class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this._getNewsUseCase) : super(InitState());
  final GetNewsUseCase _getNewsUseCase;
  String errorText = '';
  Future<void> intent(HomeIntent intentObject) async {
    switch (intentObject) {
      case GetNews():
        _getNews(
          intentObject
              .sourceId /*object from GetNews classهو بيتعامل هنا على اساس انه */,
        );
      case GetSource():
        _getSource();
    }
  }

  Future<void> _getNews(
    int
    sourceId /*احنا مش محتاجينها بس بنضرب مثال عشان نشوف لو احتجنا نبعت باراميتر هنعمل ايه*/,
  ) async {
    emit(LoadingState());
    final result = await _getNewsUseCase.call();

    switch (result) {
      case SuccsessAPI<NewsEntity>():
        emit(SuccsessState(result.data?.articles ?? []));
      case ErrorAPI<NewsEntity>():
        errorText = result.messageError;
        emit(ErrorState(errorText));
    }
  }

  Future<void> _getSource() async {}
}

/// parameters in private functions لو عاوزة ابعت
/// use saled class

sealed class HomeIntent {}

class GetNews implements HomeIntent {
  GetNews(this.sourceId);
  int sourceId;
}

class GetSource implements HomeIntent {}



/// MVVM arch (Model View ViewModel)
// class HomeCubit extends Cubit<HomeState> {
//   HomeCubit(this._repo) : super(InitState()); //new syntax حبذا تسيبه فاضى
//   HomeRepo _repo;
//   String errorText = '';

  // Future<void> getNews() async {
  //   emit(LoadingState());
  //   final result = await _repo.everything();

  //   switch (result) {
  //     case SuccsessAPI<NewsModel>():
  //       emit(SuccsessState(result.data?.articles ?? []));
  //     case ErrorAPI<NewsModel>():
  //       emit(ErrorState(result.messageError ?? ''));
  //   }
  // }
// }

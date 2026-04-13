import 'package:news_app/core/features/home/domain/entities/news_entity.dart';

sealed class HomeState {}

class InitState extends HomeState {}

class LoadingState extends HomeState {}

class SuccsessState extends HomeState {
  SuccsessState(this.listOfNews);

  final List<ArticlesEntity> listOfNews;
}

class ErrorState extends HomeState {
  ErrorState(this.error);

  final String error;
}

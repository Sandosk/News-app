// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:news_app/core/features/home/data/api/home_api.dart' as _i90;
import 'package:news_app/core/features/home/data/repository/data_source/home_data_source_imp.dart'
    as _i759;
import 'package:news_app/core/features/home/data/repository/repo/home_repo_imp.dart'
    as _i120;
import 'package:news_app/core/features/home/domain/repo/home_data_source.dart'
    as _i321;
import 'package:news_app/core/features/home/domain/repo/home_repo.dart'
    as _i652;
import 'package:news_app/core/features/home/domain/use_case/get_news_use_case.dart'
    as _i715;
import 'package:news_app/core/features/home/presentation/view_model/cubit/home_cubit.dart'
    as _i678;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i90.HomeApi>(() => _i90.HomeApi());
    gh.factory<_i321.HomeDataSource>(
      () => _i759.HomeRemoteDataSourceImp(gh<_i90.HomeApi>()),
    );
    gh.factory<_i652.HomeRepo>(
      () => _i120.HomeRepoImp(gh<_i321.HomeDataSource>()),
    );
    gh.factory<_i715.GetNewsUseCase>(
      () => _i715.GetNewsUseCase(gh<_i652.HomeRepo>()),
    );
    gh.factory<_i678.HomeCubit>(
      () => _i678.HomeCubit(gh<_i715.GetNewsUseCase>()),
    );
    return this;
  }
}

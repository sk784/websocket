// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:websocket/data/remote/ws_client.dart' as _i708;
import 'package:websocket/data/repository/ws_repository_impl.dart' as _i154;
import 'package:websocket/domain/repository/ws_repository.dart' as _i1003;
import 'package:websocket/presentation/ws_cubit.dart' as _i576;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i708.WsClient>(() => _i708.WsClient());
    gh.lazySingleton<_i1003.WsRepository>(
      () => _i154.WsRepositoryImpl(gh<_i708.WsClient>()),
    );
    gh.factory<_i576.WsCubit>(() => _i576.WsCubit(gh<_i1003.WsRepository>()));
    return this;
  }
}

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
import 'package:shared_preferences/shared_preferences.dart' as _i460;

import '../../features/auth/data/request/repository_request.dart' as _i785;
import '../../features/auth/domain/i_auth_controller/i_auth_controller.dart'
    as _i138;
import '../../features/auth/domain/i_auth_repository/i_auth_repository.dart'
    as _i97;
import '../../features/auth/presentation/bloc/auth_bloc.dart' as _i797;
import '../../features/scanning/data/request/scanning_repository_request.dart'
    as _i844;
import '../../features/scanning/domain/i_scanning_controller/i_scanning_controller.dart'
    as _i1019;
import '../../features/scanning/domain/i_scanning_repository/i_scanning_repository.dart'
    as _i1066;
import '../../features/scanning/presentation/cubit/scanning_cubit.dart'
    as _i679;
import '../config/app_config.dart' as _i650;
import '../config/fetch_config.dart' as _i113;
import '../routes/auth_guard.dart' as _i653;
import '../session/i_session_manager.dart' as _i697;
import '../session/session_manager.dart' as _i432;
import 'local_module.dart' as _i519;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final localModule = _$LocalModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => localModule.prefs,
      preResolve: true,
    );
    gh.lazySingleton<_i650.AppConfig>(() => _i650.AppConfig());
    gh.factory<_i1066.IScanningRepository>(
      () => _i844.ScanningRepositoryRequest(),
    );
    gh.factory<_i697.ISessionManager>(() => _i432.SessionManager());
    gh.factory<_i653.AuthGuard>(
      () => _i653.AuthGuard(gh<_i697.ISessionManager>()),
    );
    gh.factory<_i113.AppFetchConfig>(
      () => _i113.AppFetchConfig(
        gh<_i697.ISessionManager>(),
        gh<_i650.AppConfig>(),
      ),
    );
    gh.factory<_i1019.IScanningController>(
      () => _i1019.ScanningController(gh<_i1066.IScanningRepository>()),
    );
    gh.factory<_i679.ScanningCubit>(
      () => _i679.ScanningCubit(gh<_i1019.IScanningController>()),
    );
    gh.factory<_i519.AppFetchClient>(
      () => _i519.AppFetchClient(gh<_i113.AppFetchConfig>()),
    );
    gh.factory<_i97.IAuthRepository>(
      () => _i785.RepositoryRequest(gh<_i519.AppFetchClient>()),
    );
    gh.factory<_i138.IAuthController>(
      () => _i138.AuthController(gh<_i97.IAuthRepository>()),
    );
    gh.factory<_i797.AuthBloc>(
      () => _i797.AuthBloc(gh<_i138.IAuthController>()),
    );
    return this;
  }
}

class _$LocalModule extends _i519.LocalModule {}

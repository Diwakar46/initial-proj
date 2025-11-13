import 'package:get_it/get_it.dart';
import 'package:initial_proj/core/config/app_config.dart';
import 'package:initial_proj/core/injection/injection.dart';
import 'package:injectable/injectable.dart';

class AppEnv {
  Future<void> inject({String? env}) async {
    await configureInjection();

    switch (env) {
      case Environment.dev:
        await initDev();
        break;
      case Environment.prod:
        await initProd();
        break;
      default:
        await initDev();
    }
  }

  Future<void> initDev() async {
    GetIt.I<AppConfig>().initialize(baseUrl: '', flavorName: Environment.dev);
  }

  Future<void> initProd() async {
    GetIt.I<AppConfig>().initialize(baseUrl: '', flavorName: Environment.prod);
  }
}

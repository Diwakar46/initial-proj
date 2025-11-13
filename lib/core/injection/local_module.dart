import 'package:initial_proj/core/config/fetch_config.dart';
import 'package:injectable/injectable.dart';
import 'package:quantum_fetch/quantum_fetch.dart';
import 'package:shared_preferences/shared_preferences.dart';

@module
abstract class LocalModule {
  @preResolve
  Future<SharedPreferences> get prefs => SharedPreferences.getInstance();
}

@injectable
class AppFetchClient extends QuantumFetch {
  final AppFetchConfig fetchConfig;
  AppFetchClient(this.fetchConfig) : super(fetchConfig);
}

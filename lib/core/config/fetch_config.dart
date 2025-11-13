import 'package:initial_proj/core/session/i_session_manager.dart';
import 'package:injectable/injectable.dart';
import 'package:quantum_fetch/quantum_fetch.dart';
import 'package:quantum_fetch/src/metadata/pagination_meta_data.dart';

import 'app_config.dart';

@injectable
class AppFetchConfig extends QuantumFetchConfig {
  final ISessionManager sessionManager;
  final AppConfig appConfig;

  AppFetchConfig(this.sessionManager, this.appConfig);

  @override
  String get baseUrl => appConfig.baseUrl;

  @override
  Future<String?> get token => sessionManager.getToken();

  @override
  JsonResponseNode get successNode => JsonResponseNode(null);

  @override
  JsonResponseNode get dataNode => JsonResponseNode(null);

  @override
  PaginationMetaData get paginationMetaData => PaginationMetaData(
    rooteNode: null,
    currentPageNode: "page",
    perPageNode: "limit",
    totalNode: "total",
  );

  @override
  String get tokenPrefix => "Bearer ";
}

import 'package:initial_proj/constants/app_endpoints.dart';
import 'package:initial_proj/core/injection/local_module.dart';
import 'package:initial_proj/core/models/user_model.dart';
import 'package:initial_proj/features/auth/domain/i_auth_repository/i_auth_repository.dart';
import 'package:injectable/injectable.dart';
import 'package:quantum_fetch/quantum_fetch.dart' show APIResponse;

@Injectable(as: IAuthRepository)
class RepositoryRequest implements IAuthRepository {
  final AppFetchClient _client;

  RepositoryRequest(this._client);

  @override
  Future<APIResponse<UserModel>> login({
    required String email,
    required String password,
  }) async {
    return await _client.post<UserModel>(
      AppEndpoints.login,
      decoder: UserModel.fromJson,
      body: {"email": email, "password": password},
    );
  }
}

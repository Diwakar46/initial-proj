import 'package:initial_proj/core/models/user_model.dart';
import 'package:initial_proj/features/auth/domain/i_auth_repository/i_auth_repository.dart';
import 'package:injectable/injectable.dart';
import 'package:quantum_fetch/quantum_fetch.dart';

abstract class IAuthController {
  Future<APIResponse<UserModel>> login({
    required String email,
    required String password,
  });
}

@Injectable(as: IAuthController)
class AuthController implements IAuthController {
  final IAuthRepository _repository;

  AuthController(this._repository);
  @override
  Future<APIResponse<UserModel>> login({
    required String email,
    required String password,
  }) async {
    return _repository.login(email: email, password: password);
  }
}

import 'package:initial_proj/core/models/user_model.dart';
import 'package:quantum_fetch/quantum_fetch.dart';

abstract class IAuthRepository {
  Future<APIResponse<UserModel>> login({
    required String email,
    required String password,
  });
}

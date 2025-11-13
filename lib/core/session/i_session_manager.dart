import 'package:initial_proj/core/models/user_model.dart';

abstract class ISessionManager {
  Future<void> saveUser({required UserModel user});
  Future<UserModel?> getUser();

  Future<void> clearSession();

  Future<bool> get isAuthenticated;

  Future<String?> getToken();
  Future<void> saveToken({required String token});
}

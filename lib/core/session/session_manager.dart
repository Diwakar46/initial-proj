import 'package:initial_proj/core/injection/injection.dart';
import 'package:initial_proj/core/models/user_model.dart';
import 'package:initial_proj/core/session/i_session_manager.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

@Injectable(as: ISessionManager)
class SessionManager implements ISessionManager {
  final SharedPreferences preferences;

  SessionManager() : preferences = getIt<SharedPreferences>();

  @override
  Future<void> clearSession() {
    // TODO: implement clearSession
    throw UnimplementedError();
  }

  @override
  Future<String?> getToken() {
    // TODO: implement getToken
    throw UnimplementedError();
  }

  @override
  Future<UserModel?> getUser() {
    // TODO: implement getUser
    throw UnimplementedError();
  }

  @override
  // TODO: implement isAuthenticated
  Future<bool> get isAuthenticated => throw UnimplementedError();

  @override
  Future<void> saveToken({required String token}) {
    // TODO: implement saveToken
    throw UnimplementedError();
  }

  @override
  Future<void> saveUser({required UserModel user}) {
    // TODO: implement saveUser
    throw UnimplementedError();
  }
}

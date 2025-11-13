import 'package:auto_route/auto_route.dart';
import 'package:initial_proj/core/routes/app_routes.gr.dart';
import 'package:initial_proj/core/session/i_session_manager.dart';
import 'package:injectable/injectable.dart';

@injectable
class AuthGuard extends AutoRouteGuard {
  final ISessionManager _sessionManager;

  AuthGuard(this._sessionManager);
  @override
  void onNavigation(NavigationResolver resolver, StackRouter router) {
    _sessionManager.isAuthenticated.then((isAuthenticated) {
      if (isAuthenticated) {
        resolver.next(true);
      } else {
        router.push(LoginRoute());
      }
    });
  }
}

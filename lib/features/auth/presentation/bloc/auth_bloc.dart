import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:initial_proj/core/models/user_model.dart';
import 'package:initial_proj/features/auth/domain/i_auth_controller/i_auth_controller.dart';
import 'package:injectable/injectable.dart';

part 'auth_bloc.freezed.dart';
part 'auth_event.dart';
part 'auth_state.dart';

@injectable
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final IAuthController _authController;
  AuthBloc(this._authController) : super(_Initial()) {
    on<AuthEvent>((event, emit) async {
      event.whenOrNull(
        login: (email, password) async {
          emit(const AuthState.loading());
          final result = await _authController.login(
            email: email,
            password: password,
          );
          result.success
              ? emit(AuthState.success(user: result.data))
              : emit(
                  AuthState.fail(
                    message: result.message ?? "An error occurred",
                  ),
                );
        },
      );
    });
  }
}

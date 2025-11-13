part of 'auth_bloc.dart';

@freezed
class AuthState with _$AuthState {
  const factory AuthState.initial() = _Initial;
  const factory AuthState.loading() = _Loading;
  const factory AuthState.fail({required String message}) = _Fail;
  const factory AuthState.success({UserModel? user}) = _Success;
}

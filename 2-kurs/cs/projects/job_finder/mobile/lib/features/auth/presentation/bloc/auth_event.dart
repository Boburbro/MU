part of 'auth_bloc.dart';

@freezed
sealed class AuthEvent with _$AuthEvent {
  const factory AuthEvent.started() = AuthStarted;
  const factory AuthEvent.loginRequested({
    required String username,
    required String password,
  }) = AuthLoginRequested;
  const factory AuthEvent.registerRequested({
    required String username,
    required String password,
    required UserRole role,
  }) = AuthRegisterRequested;
  const factory AuthEvent.logoutRequested() = AuthLogoutRequested;
  const factory AuthEvent.sessionExpired() = AuthSessionExpired;
}

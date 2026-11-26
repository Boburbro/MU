import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failure.dart';
import '../../domain/entities/user.dart';
import '../../domain/usecases/auth_usecases.dart';

part 'auth_bloc.freezed.dart';
part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc({
    required LoginUseCase login,
    required RegisterUseCase register,
    required RestoreSessionUseCase restoreSession,
    required LogoutUseCase logout,
  }) : _login = login,
       _register = register,
       _restoreSession = restoreSession,
       _logout = logout,
       super(const AuthState()) {
    on<AuthStarted>(_onStarted);
    on<AuthLoginRequested>(_onLogin);
    on<AuthRegisterRequested>(_onRegister);
    on<AuthLogoutRequested>(_onLogout);
    on<AuthSessionExpired>(_onLogout);
  }

  final LoginUseCase _login;
  final RegisterUseCase _register;
  final RestoreSessionUseCase _restoreSession;
  final LogoutUseCase _logout;

  Future<void> _onStarted(AuthStarted event, Emitter<AuthState> emit) async {
    final user = await _restoreSession();
    emit(
      user == null
          ? const AuthState(status: AuthStatus.unauthenticated)
          : AuthState(status: AuthStatus.authenticated, user: user),
    );
  }

  Future<void> _onLogin(AuthLoginRequested event, Emitter<AuthState> emit) =>
      _authenticate(emit, () => _login(username: event.username, password: event.password));

  Future<void> _onRegister(AuthRegisterRequested event, Emitter<AuthState> emit) => _authenticate(
    emit,
    () => _register(username: event.username, password: event.password, role: event.role),
  );

  Future<void> _authenticate(Emitter<AuthState> emit, Future<User> Function() run) async {
    emit(const AuthState(status: AuthStatus.authenticating));
    try {
      final user = await run();
      if (user.role == UserRole.admin) {
        // Admin faqat web panel orqali kiradi.
        await _logout();
        emit(const AuthState(
          status: AuthStatus.unauthenticated,
          error: 'Admin hisobi uchun web panelga kiring',
        ));
        return;
      }
      emit(AuthState(status: AuthStatus.authenticated, user: user));
    } on Failure catch (e) {
      emit(AuthState(status: AuthStatus.unauthenticated, error: e.message));
    }
  }

  Future<void> _onLogout(AuthEvent event, Emitter<AuthState> emit) async {
    await _logout();
    emit(const AuthState(status: AuthStatus.unauthenticated));
  }
}

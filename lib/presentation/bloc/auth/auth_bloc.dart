import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/models/user_model.dart';
import '../../../data/repositories/auth_repository.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository repository;

  AuthBloc({required this.repository}) : super(const AuthInitial()) {
    on<LoginUserEvent>(_onLoginUser);
    on<RegisterUserEvent>(_onRegisterUser);
    on<CheckAuthStatusEvent>(_onCheckAuthStatus);
    on<LogoutUserEvent>(_onLogoutUser);
  }

  /// Handle user login with token persistence
  Future<void> _onLoginUser(
    LoginUserEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    try {
      final user = await repository.login(
        email: event.email,
        password: event.password,
      );
      emit(AuthSuccess(user));
    } catch (e) {
      emit(AuthFailure(e.toString()));
    }
  }

  /// Handle new user registration
  Future<void> _onRegisterUser(
    RegisterUserEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    try {
      final user = await repository.register(
        firstName: event.firstName,
        lastName: event.lastName,
        email: event.email,
        password: event.password,
        captchaToken: event.captchaToken,
      );
      emit(AuthSuccess(user));
    } catch (e) {
      emit(AuthFailure(e.toString()));
    }
  }

  /// Check authentication status on app start
  Future<void> _onCheckAuthStatus(
    CheckAuthStatusEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    try {
      final isAuthenticated = await repository.isAuthenticated();

      if (isAuthenticated) {
        // Create a default user with basic info
        final user = UserModel(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          firstName: 'User',
          lastName: '',
          email: '',
          createdAt: DateTime.now(),
        );
        emit(AuthSuccess(user));
        return;
      }
      emit(const AuthInitial());
    } catch (e) {
      emit(const AuthInitial());
    }
  }

  /// Handle user logout
  Future<void> _onLogoutUser(
    LogoutUserEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    try {
      await repository.logout();
      emit(const AuthInitial());
    } catch (e) {
      emit(AuthFailure(e.toString()));
    }
  }
}

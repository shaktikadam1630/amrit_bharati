part of 'auth_bloc.dart';

/// Base class for all authentication events
abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object> get props => [];
}

/// Event to perform user login
class LoginUserEvent extends AuthEvent {
  final String email;
  final String password;

  const LoginUserEvent({required this.email, required this.password});

  @override
  List<Object> get props => [email, password];
}

/// Event to register a new user
class RegisterUserEvent extends AuthEvent {
  final String firstName;
  final String lastName;
  final String email;
  final String password;
  final String captchaToken;

  const RegisterUserEvent({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.password,
    required this.captchaToken,
  });

  @override
  List<Object> get props => [
    firstName,
    lastName,
    email,
    password,
    captchaToken,
  ];
}

/// Event to check persisted auth/token on app start
class CheckAuthStatusEvent extends AuthEvent {
  const CheckAuthStatusEvent();
}

/// Event to logout user
class LogoutUserEvent extends AuthEvent {
  const LogoutUserEvent();
}

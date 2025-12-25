import 'package:equatable/equatable.dart';

abstract class AuthState extends Equatable {
  @override
  List<Object?> get props => [];
}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthCodeSent extends AuthState {}

class AuthError extends AuthState {
  final String message;
  AuthError(this.message);
  @override
  List<Object?> get props => [message];
}

class AuthCodeVerified extends AuthState {}

class AuthRegistered extends AuthState {}

class AuthLoggedIn extends AuthState {}

class AuthPasswordResetSuccess extends AuthState {}

class AuthGuest extends AuthState {}

import 'package:firebase_auth/firebase_auth.dart';

abstract class AuthEvent {}

class AuthStateChanged extends AuthEvent {
  final User? user;

  AuthStateChanged({this.user});
}

class SignInWithGoogleRequested extends AuthEvent {}

class SignOutRequested extends AuthEvent {}

class LoginRequested extends AuthEvent {
  final String email;
  final String password;

  LoginRequested(this.email, this.password);
}

class RegisterRequested extends AuthEvent {
  final String fullName;
  final String email;
  final String password;

  RegisterRequested(this.fullName, this.email, this.password);
}

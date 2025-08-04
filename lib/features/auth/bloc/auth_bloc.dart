import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tripnest/features/auth/repository/user_repository.dart';
import 'auth_event.dart';
import 'auth_state.dart';
import '../repository/auth_repository.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository _authRepository;
  final UserRepository _userRepository;
  StreamSubscription<User?>? _userSubscription;

  AuthBloc(this._authRepository, this._userRepository) : super(AuthInitial()) {
    _userSubscription = _authRepository.user.listen((user) {
      add(AuthStateChanged(user: user));
    });

    on<AuthStateChanged>((event, emit) async {
      print(
        'AuthBloc: AuthStateChanged event alındı. User: ${event.user?.email}',
      );
      if (event.user != null) {
        // Kullanıcı Firestore'a eklenir veya bilgileri güncellenir.
        await _userRepository.addUser(event.user!);
        emit(Authenticated(event.user!));
        print('AuthBloc: Authenticated durumu yayınlandı.');
      } else {
        emit(Unauthenticated());
        print('AuthBloc: Unauthenticated durumu yayınlandı.');
      }
    });

    on<LoginRequested>((event, emit) async {
      print('AuthBloc: LoginRequested event alındı.');
      emit(AuthLoading());
      try {
        await _authRepository.signIn(event.email, event.password);
      } catch (e) {
        emit(AuthFailure(e.toString()));
        print('AuthBloc: Login hatası: $e');
      }
    });

    on<RegisterRequested>((event, emit) async {
      print('AuthBloc: RegisterRequested event alındı.');
      emit(AuthLoading());
      try {
        await _authRepository.register(event.fullName, event.email, event.password);
      } catch (e) {
        emit(AuthFailure(e.toString()));
        print('AuthBloc: Register hatası: $e');
      }
    });

    on<SignInWithGoogleRequested>((event, emit) async {
      print('AuthBloc: SignInWithGoogleRequested event alındı.');
      emit(AuthLoading());
      try {
        await _authRepository.signInWithGoogle();
      } catch (e) {
        emit(AuthFailure(e.toString()));
        print('AuthBloc: Google ile giriş hatası: $e');
      }
    });

    on<SignOutRequested>((event, emit) async {
      print('AuthBloc: SignOutRequested event alındı.');
      emit(AuthLoading());
      try {
        await _authRepository.signOut();
      } catch (e) {
        emit(AuthFailure(e.toString()));
        print('AuthBloc: Çıkış hatası: $e');
      }
    });
  }

  @override
  Future<void> close() {
    _userSubscription?.cancel();
    return super.close();
  }
}

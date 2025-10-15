/// Template for auth_cubit.dart file
class AuthCubitTemplate {
  static String get content => '''
import 'package:flutter_bloc/flutter_bloc.dart';
import '../repositories/auth_repository.dart';

class AuthState {
  final bool isAuthenticated;
  final bool isLoading;
  final String? error;

  const AuthState({this.isAuthenticated = false, this.isLoading = false, this.error});

  AuthState copyWith({bool? isAuthenticated, bool? isLoading, String? error}) => AuthState(
        isAuthenticated: isAuthenticated ?? this.isAuthenticated,
        isLoading: isLoading ?? this.isLoading,
        error: error,
      );
}

class AuthCubit extends Cubit<AuthState> {
  final AuthRepository _repository;
  AuthCubit(this._repository) : super(const AuthState());

  Future<void> signIn(String email, String password) async {
    emit(state.copyWith(isLoading: true, error: null));
    try {
      final ok = await _repository.signIn(email, password);
      emit(state.copyWith(isLoading: false, isAuthenticated: ok));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  Future<void> signOut() async {
    emit(state.copyWith(isLoading: true, error: null));
    await _repository.signOut();
    emit(state.copyWith(isLoading: false, isAuthenticated: false));
  }
}
''';
}

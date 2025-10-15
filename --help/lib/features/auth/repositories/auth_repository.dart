import '../adapters/auth_adapter.dart';

class AuthRepository {
  final AuthAdapter adapter;
  AuthRepository(this.adapter);

  Future<bool> signIn(String email, String password) => adapter.signIn(email, password);
  Future<void> signOut() => adapter.signOut();
}

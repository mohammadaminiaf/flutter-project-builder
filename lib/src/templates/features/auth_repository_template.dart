/// Template for auth_repository.dart file
class AuthRepositoryTemplate {
  static String get content => '''
import '../adapters/auth_adapter.dart';

class AuthRepository {
  final AuthAdapter adapter;
  AuthRepository(this.adapter);

  Future<bool> signIn(String email, String password) => adapter.signIn(email, password);
  Future<void> signOut() => adapter.signOut();
}
''';
}

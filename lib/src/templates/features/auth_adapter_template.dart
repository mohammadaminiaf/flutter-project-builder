/// Template for auth_adapter.dart file
class AuthAdapterTemplate {
  static String get content => '''
abstract class AuthAdapter {
  Future<bool> signIn(String email, String password);
  Future<void> signOut();
}

class InMemoryAuthAdapter implements AuthAdapter {
  bool _signedIn = false;

  @override
  Future<bool> signIn(String email, String password) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    _signedIn = true;
    return _signedIn;
  }

  @override
  Future<void> signOut() async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
    _signedIn = false;
  }
}
''';
}

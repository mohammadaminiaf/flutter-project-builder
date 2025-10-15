/// Template for endpoints.dart file
class EndpointsTemplate {
  static String get content => '''
class Endpoints {
  static const String baseUrl = 'https://api.example.com';
  static const String auth = '/auth';
  static const String login = '/login';
  static const String logout = '/logout';
  static const String profile = '/profile';
}
''';
}

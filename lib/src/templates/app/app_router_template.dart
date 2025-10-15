/// Template for app_router.dart file
class AppRouterTemplate {
  static String get content => '''
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import '../../features/auth/screens/home_screen.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: <RouteBase>[
      GoRoute(
        path: '/',
        name: 'home',
        builder: (BuildContext context, GoRouterState state) => const HomeScreen(),
      ),
    ],
  );
}
''';
}

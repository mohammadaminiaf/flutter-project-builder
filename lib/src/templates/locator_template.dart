/// Template for locator.dart file
class LocatorTemplate {
  static String get content => '''
import 'package:get_it/get_it.dart';
import 'features/auth/adapters/auth_adapter.dart';
import 'features/auth/repositories/auth_repository.dart';

final GetIt locator = GetIt.instance;

Future<void> initLocator() async {
  // Adapters
  locator.registerLazySingleton<AuthAdapter>(() => InMemoryAuthAdapter());

  // Repositories
  locator.registerLazySingleton<AuthRepository>(() => AuthRepository(locator()));
}
''';
}

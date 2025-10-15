class FilesList {
  static List<String> getFiles() {
    return [
      // Root Files
      'lib/locator.dart',
      'lib/bloc_providers.dart',
      'lib/main.dart',
      
      // App Files
      'lib/app/routes/app_router.dart',
      'lib/app/themes/app_theme.dart',

      // Core Files
      'lib/core/constants/endpoints.dart',
      'lib/core/constants/database_keys.dart',
      'lib/core/database/secure_storage_helper.dart',

      // Auth Feature Files
      'lib/features/auth/adapters/auth_adapter.dart',
      'lib/features/auth/repositories/auth_repository.dart',
      'lib/features/auth/cubits/auth_cubit.dart',
      'lib/features/auth/screens/home_screen.dart',
    ];
  }
}

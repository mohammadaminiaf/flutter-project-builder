class FoldersList {
  static List<String> getFolders() {
    // List of folders to be created
    return [
      // Core folder
      'lib/core',
      'lib/core/common',
      'lib/core/common/widgets',
      'lib/core/common/views',
      'lib/core/components',
      'lib/core/constants',
      'lib/core/database',
      'lib/core/extensions',
      'lib/core/mixins',
      'lib/core/models',
      'lib/core/services',
      'lib/core/utils',
      'lib/core/views',
      // App folder
      'lib/app',
      'lib/app/themes',
      'lib/app/routes',

      // Feature based folders
      'lib/features',
      'lib/features/auth',
      'lib/features/auth/adapters',
      'lib/features/auth/cubits',
      'lib/features/auth/models',
      'lib/features/auth/repositories',
      'lib/features/auth/screens',
      'lib/features/auth/models',
      'assets/images',
      'assets/icons',
      'assets/fonts',
    ];
  }
}

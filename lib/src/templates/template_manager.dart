import 'dart:io';

import 'main_template.dart';
import 'locator_template.dart';
import 'bloc_providers_template.dart';
import 'app/app_theme_template.dart';
import 'app/app_router_template.dart';
import 'features/auth_adapter_template.dart';
import 'features/auth_repository_template.dart';
import 'features/auth_cubit_template.dart';
import 'features/home_screen_template.dart';
import 'core/endpoints_template.dart';
import 'core/database_keys_template.dart';
import 'core/secure_storage_helper_template.dart';

/// Manages all file templates for the project generator
class TemplateManager {
  /// Writes all template files to the project directory
  static Future<void> writeAllTemplates(Directory projectDir) async {
    // Main files
    await _writeTemplate(projectDir, 'lib/main.dart', MainTemplate.content);
    await _writeTemplate(projectDir, 'lib/locator.dart', LocatorTemplate.content);
    await _writeTemplate(projectDir, 'lib/bloc_providers.dart', BlocProvidersTemplate.content);

    // App files
    await _writeTemplate(projectDir, 'lib/app/themes/app_theme.dart', AppThemeTemplate.content);
    await _writeTemplate(projectDir, 'lib/app/routes/app_router.dart', AppRouterTemplate.content);

    // Auth feature files
    await _writeTemplate(projectDir, 'lib/features/auth/adapters/auth_adapter.dart', AuthAdapterTemplate.content);
    await _writeTemplate(projectDir, 'lib/features/auth/repositories/auth_repository.dart', AuthRepositoryTemplate.content);
    await _writeTemplate(projectDir, 'lib/features/auth/cubits/auth_cubit.dart', AuthCubitTemplate.content);
    await _writeTemplate(projectDir, 'lib/features/auth/screens/home_screen.dart', HomeScreenTemplate.content);

    // Core files
    await _writeTemplate(projectDir, 'lib/core/constants/endpoints.dart', EndpointsTemplate.content);
    await _writeTemplate(projectDir, 'lib/core/constants/database_keys.dart', DatabaseKeysTemplate.content);
    await _writeTemplate(projectDir, 'lib/core/database/secure_storage_helper.dart', SecureStorageHelperTemplate.content);
  }

  /// Writes a single template to a file
  static Future<void> _writeTemplate(Directory projectDir, String filePath, String content) async {
    try {
      final file = File('${projectDir.path}/$filePath');
      final parentDir = file.parent;
      
      // Ensure parent directory exists
      if (!parentDir.existsSync()) {
        parentDir.createSync(recursive: true);
      }
      
      // Write the content
      file.writeAsStringSync(content);
      print('📄 Created $filePath');
    } catch (e) {
      print('❌ Error creating $filePath: $e');
    }
  }

  /// Gets a specific template by file path
  static String? getTemplate(String filePath) {
    switch (filePath) {
      case 'lib/main.dart':
        return MainTemplate.content;
      case 'lib/locator.dart':
        return LocatorTemplate.content;
      case 'lib/bloc_providers.dart':
        return BlocProvidersTemplate.content;
      case 'lib/app/themes/app_theme.dart':
        return AppThemeTemplate.content;
      case 'lib/app/routes/app_router.dart':
        return AppRouterTemplate.content;
      case 'lib/features/auth/adapters/auth_adapter.dart':
        return AuthAdapterTemplate.content;
      case 'lib/features/auth/repositories/auth_repository.dart':
        return AuthRepositoryTemplate.content;
      case 'lib/features/auth/cubits/auth_cubit.dart':
        return AuthCubitTemplate.content;
      case 'lib/features/auth/screens/home_screen.dart':
        return HomeScreenTemplate.content;
      case 'lib/core/constants/endpoints.dart':
        return EndpointsTemplate.content;
      case 'lib/core/constants/database_keys.dart':
        return DatabaseKeysTemplate.content;
      case 'lib/core/database/secure_storage_helper.dart':
        return SecureStorageHelperTemplate.content;
      default:
        return null;
    }
  }
}

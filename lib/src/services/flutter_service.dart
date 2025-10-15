import 'dart:io';
import '../utils/path_utils.dart';
import 'project_setup_service.dart';

/// Service responsible for Flutter project creation operations
class FlutterService {
  /// Creates a new Flutter project with the given name
  /// 
  /// Returns true if successful, false otherwise
  static Future<bool> createProject(String projectName) async {
    final projectDir = Directory(projectName);
    
    if (projectDir.existsSync()) {
      print('❌ Folder "$projectName" already exists. Choose another name.');
      return false;
    }

    print('🚀 Creating new Flutter project "$projectName"...');

    try {
      final flutterPath = PathUtils.findFlutterPath();
      final result = await Process.run(flutterPath, ['create', projectName]);

      if (result.exitCode != 0) {
        print('❌ Flutter create failed:\n${result.stderr}');
        return false;
      }

      print('✅ Flutter project created successfully!\n');

      // After creating the project, run additional setup (folders, files, templates, deps)
      await ProjectSetupService.addBaseSetup(Directory(projectName));
      return true;
    } catch (e) {
      print('❌ Error creating Flutter project: $e');
      return false;
    }
  }
}

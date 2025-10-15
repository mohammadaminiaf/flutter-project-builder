import 'dart:io';

class FileCreator {
  static void createFile({
    required Directory projectDir,
    required String filePath,
  }) {
    final file = File('${projectDir.path}/$filePath');
    final parentDir = file.parent;
    if (!parentDir.existsSync()) {
      print('⚠️  Skipped $filePath: Parent folder does not exist.');
    }
    if (!file.existsSync()) {
      file.createSync(recursive: false);
      print('📄 Created $filePath');
    }
  }
}

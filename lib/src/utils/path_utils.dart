import 'dart:io';

/// Utility class for path-related operations
class PathUtils {
  /// Finds the Flutter executable path
  /// 
  /// First searches in PATH, then falls back to common installation paths
  static String findFlutterPath() {
    // Try to find flutter from PATH first
    final paths = Platform.environment['PATH']?.split(Platform.isWindows ? ';' : ':') ?? [];
    
    for (final path in paths) {
      final flutter = File(
        '$path${Platform.pathSeparator}flutter${Platform.isWindows ? '.bat' : ''}',
      );
      if (flutter.existsSync()) return flutter.path;
    }

    // Fallback: you can also manually set your Flutter path here if needed
    // Example Windows default:
    return r'C:\Users\Mohammadd\dev\flutter\bin\flutter.bat';
  }
}

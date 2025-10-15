/// Template for app_theme.dart file
class AppThemeTemplate {
  static String get content => '''
import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
      iconButtonTheme: const IconButtonThemeData(
        style: ButtonStyle(iconColor: WidgetStatePropertyAll(Colors.indigo)),
      ),
    );
  }
}
''';
}

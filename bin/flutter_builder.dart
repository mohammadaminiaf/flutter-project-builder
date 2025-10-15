import 'dart:io';

import 'package:flutter_builder/flutter_builder.dart';

Future<void> main(List<String> arguments) async {
  //! Show an error if project name isn't provided
  if (arguments.isEmpty) {
    print("Usage: flutter_builder <project_name>");
    exit(1);
  }

  //! Create Flutter project
  final projectName = arguments.first.trim();
  final success = await FlutterService.createProject(projectName);
  if (!success) {
    exit(1);
  }

  //! Add custom setup
  final projectDir = Directory(projectName);
  await ProjectSetupService.addBaseSetup(projectDir);

  print('\n✨ Project "$projectName" setup complete!');
}

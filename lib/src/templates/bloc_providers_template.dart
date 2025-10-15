/// Template for bloc_providers.dart file
class BlocProvidersTemplate {
  static String get content => '''
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'features/auth/cubits/auth_cubit.dart';
import 'features/auth/repositories/auth_repository.dart';
import 'locator.dart';

class BlocProviders {
  static Widget build({required Widget child}) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthCubit>(
          create: (_) => AuthCubit(locator<AuthRepository>()),
        ),
      ],
      child: child,
    );
  }
}
''';
}

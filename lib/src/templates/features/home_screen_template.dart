/// Template for home_screen.dart file
class HomeScreenTemplate {
  static String get content => '''
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../auth/cubits/auth_cubit.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Center(
        child: BlocBuilder<AuthCubit, AuthState>(
          builder: (context, state) {
            if (state.isLoading) return const CircularProgressIndicator();
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(state.isAuthenticated ? Icons.verified_outlined : Icons.lock_outline, size: 64),
                const SizedBox(height: 16),
                Text(state.isAuthenticated ? 'Signed In' : 'Signed Out'),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    OutlinedButton(
                      onPressed: () => context.read<AuthCubit>().signIn('demo@example.com', 'password'),
                      child: const Text('Sign In'),
                    ),
                    const SizedBox(width: 12),
                    OutlinedButton(
                      onPressed: () => context.read<AuthCubit>().signOut(),
                      child: const Text('Sign Out'),
                    ),
                  ],
                )
              ],
            );
          },
        ),
      ),
    );
  }
}
''';
}

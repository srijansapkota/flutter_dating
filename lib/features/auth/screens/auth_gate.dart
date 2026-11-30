import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:datingappflutter/common/models/user_profile.dart';
import 'package:datingappflutter/features/auth/provider/auth_provider.dart';
import 'package:datingappflutter/features/auth/screens/auth_screen.dart';
import 'package:datingappflutter/features/home/screens/main_screen.dart';
import 'package:datingappflutter/features/profile/provider/current_profile_provider.dart';
import 'package:datingappflutter/features/profile/screens/edit_profile_screen.dart';

class AuthGate extends ConsumerWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLoading = ref.watch(authLoadingProvider);
    final user = ref.watch(currentUserProvider);

    if (isLoading) return const _Splash();
    if (user == null) return const AuthScreen();

    final profile = ref.watch(currentProfileProvider);

    return profile.when(
      skipLoadingOnReload: true,
      loading: () => const _Splash(),
      error: (error, stackTrace) => const MainScreen(),
      data: (data) => data != null && _isIncomplete(data)
          ? EditProfileScreen(profile: data, onboarding: true)
          : const MainScreen(),
    );
  }

  bool _isIncomplete(UserProfile profile) {
    return profile.gender == 'other' || profile.bio.trim().isEmpty;
  }
}

class _Splash extends StatelessWidget {
  const _Splash();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: CircularProgressIndicator()));
  }
}

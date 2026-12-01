import 'package:datingappflutter/common/models/user_profile.dart';
import 'package:datingappflutter/features/auth/providers/auth_provider.dart';
import 'package:datingappflutter/features/auth/screens/auth_screen.dart';
import 'package:datingappflutter/features/auth/screens/splash_screen.dart';
import 'package:datingappflutter/features/home/screens/home_screen.dart';
import 'package:datingappflutter/features/profile/providers/current_profile_provider.dart';
import 'package:datingappflutter/features/profile/screens/edit_profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AuthGate extends ConsumerWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLoading = ref.watch(isAuthLoadingProvider);
    final user = ref.watch(currentUserProvider);

    if (isLoading) return const SplashScreen();
    if (user == null) return const AuthScreen();

    final currentProfile = ref.watch(currentProfileProvider);

    return currentProfile.when(
      skipLoadingOnReload: true,
      loading: () => const SplashScreen(),
      error: (error, stackTrace) => const HomeScreen(),
      data: (profile) => profile != null && _isProfileIncomplete(profile)
          ? EditProfileScreen(profile: profile, isOnboarding: true)
          : const HomeScreen(),
    );
  }

  bool _isProfileIncomplete(UserProfile profile) {
    return profile.gender == 'other' || profile.bio.trim().isEmpty;
  }
}

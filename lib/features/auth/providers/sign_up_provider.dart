import 'package:datingappflutter/features/auth/models/sign_up_details.dart';
import 'package:datingappflutter/features/auth/providers/auth_form_state.dart';
import 'package:datingappflutter/features/auth/providers/auth_provider.dart';
import 'package:datingappflutter/features/auth/utils/auth_form_helpers.dart';
import 'package:datingappflutter/features/profile/providers/current_profile_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

enum SignUpOutcome { signedIn, confirmEmail, failed }

class SignUpNotifier extends Notifier<AuthFormState> {
  @override
  AuthFormState build() => const AuthFormState();

  Future<SignUpOutcome> submit({
    required String email,
    required String password,
    required SignUpDetails details,
  }) async {
    state = state.copyWith(isLoading: true);
    final authService = ref.read(authServiceProvider);

    try {
      final hasSession = await authService.signUp(
        email: email,
        password: password,
        details: details,
      );
      state = state.copyWith(isLoading: false);

      if (!hasSession) return SignUpOutcome.confirmEmail;

      ref.invalidate(currentProfileProvider);
      return SignUpOutcome.signedIn;
    } catch (error) {
      state = state.copyWith(isLoading: false, error: authErrorMessage(error));

      if (authService.currentUser == null) return SignUpOutcome.failed;

      ref.invalidate(currentProfileProvider);
      return SignUpOutcome.signedIn;
    }
  }
}

final signUpProvider = NotifierProvider<SignUpNotifier, AuthFormState>(
  SignUpNotifier.new,
);

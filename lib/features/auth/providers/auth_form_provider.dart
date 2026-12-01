import 'package:datingappflutter/features/auth/providers/auth_form_state.dart';
import 'package:datingappflutter/features/auth/providers/auth_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthFormNotifier extends Notifier<AuthFormState> {
  @override
  AuthFormState build() => const AuthFormState();

  void setIsSignUp(bool value) {
    state = state.copyWith(isSignUp: value, error: null);
  }

  Future<void> submit({
    required String email,
    required String password,
    required String? gender,
  }) async {
    state = state.copyWith(isLoading: true, error: null);
    final authService = ref.read(authServiceProvider);

    try {
      if (state.isSignUp) {
        final hasSession = await authService.signUp(
          email: email,
          password: password,
          gender: gender!,
        );
        if (!hasSession) {
          state = state.copyWith(
            isLoading: false,
            error: 'Please check your email for a confirmation link',
          );
          return;
        }
      } else {
        await authService.signIn(email: email, password: password);
      }
      state = state.copyWith(isLoading: false);
    } on AuthException catch (exception) {
      state = state.copyWith(isLoading: false, error: exception.message);
    } catch (_) {
      state = state.copyWith(
        isLoading: false,
        error: 'An unexpected error occurred',
      );
    }
  }
}

final authFormProvider = NotifierProvider<AuthFormNotifier, AuthFormState>(
  AuthFormNotifier.new,
);

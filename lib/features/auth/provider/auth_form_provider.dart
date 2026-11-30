import 'package:datingappflutter/features/auth/provider/auth_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthFormState {
  const AuthFormState({
    this.isSignUp = false,
    this.loading = false,
    this.error,
  });

  final bool isSignUp;
  final bool loading;
  final String? error;

  AuthFormState copyWith({bool? isSignUp, bool? loading, String? error}) {
    return AuthFormState(
      isSignUp: isSignUp ?? this.isSignUp,
      loading: loading ?? this.loading,
      error: error,
    );
  }
}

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
    state = state.copyWith(loading: true, error: null);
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
            loading: false,
            error: 'Please check your email for a confirmation link',
          );
          return;
        }
      } else {
        await authService.signIn(email: email, password: password);
      }
      state = state.copyWith(loading: false);
    } on AuthException catch (e) {
      state = state.copyWith(loading: false, error: e.message);
    } catch (_) {
      state = state.copyWith(
        loading: false,
        error: 'An unexpected error occurred',
      );
    }
  }
}

final authFormProvider = NotifierProvider<AuthFormNotifier, AuthFormState>(
  AuthFormNotifier.new,
);

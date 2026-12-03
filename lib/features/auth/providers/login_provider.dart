import 'package:datingappflutter/features/auth/providers/auth_form_state.dart';
import 'package:datingappflutter/features/auth/providers/auth_provider.dart';
import 'package:datingappflutter/features/auth/utils/auth_form_helpers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LoginNotifier extends Notifier<AuthFormState> {
  @override
  AuthFormState build() => const AuthFormState();

  Future<void> submit({required String email, required String password}) async {
    state = state.copyWith(isLoading: true);

    try {
      await ref
          .read(authServiceProvider)
          .signIn(email: email, password: password);
      state = state.copyWith(isLoading: false);
    } catch (error) {
      state = state.copyWith(isLoading: false, error: authErrorMessage(error));
    }
  }
}

final loginProvider = NotifierProvider<LoginNotifier, AuthFormState>(
  LoginNotifier.new,
);

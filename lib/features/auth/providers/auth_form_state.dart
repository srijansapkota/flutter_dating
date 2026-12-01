class AuthFormState {
  const AuthFormState({
    this.isSignUp = false,
    this.isLoading = false,
    this.error,
  });

  final bool isSignUp;
  final bool isLoading;
  final String? error;

  AuthFormState copyWith({bool? isSignUp, bool? isLoading, String? error}) {
    return AuthFormState(
      isSignUp: isSignUp ?? this.isSignUp,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

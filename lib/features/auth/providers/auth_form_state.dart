class AuthFormState {
  const AuthFormState({this.isLoading = false, this.error});

  final bool isLoading;
  final String? error;

  AuthFormState copyWith({bool? isLoading, String? error}) {
    return AuthFormState(isLoading: isLoading ?? this.isLoading, error: error);
  }
}

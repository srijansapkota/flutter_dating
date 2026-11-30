import 'package:datingappflutter/core/supabase_client.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {
  const AuthService();

  User? get currentUser => supabase.auth.currentUser;

  Stream<AuthState> get onAuthStateChange => supabase.auth.onAuthStateChange;

  Future<bool> signUp({
    required String email,
    required String password,
    required String gender,
  }) async {
    final res = await supabase.auth.signUp(email: email, password: password);
    final user = res.user;

    if (user != null) {
      await supabase.from('users').update({'gender': gender}).eq('id', user.id);
    }

    return res.session != null;
  }

  Future<void> signIn({required String email, required String password}) async {
    await supabase.auth.signInWithPassword(email: email, password: password);
  }

  Future<void> signOut() => supabase.auth.signOut();
}

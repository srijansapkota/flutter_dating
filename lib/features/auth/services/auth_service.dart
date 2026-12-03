import 'package:datingappflutter/core/supabase_client.dart';
import 'package:datingappflutter/features/auth/models/sign_up_details.dart';
import 'package:datingappflutter/features/profile/services/profile_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {
  const AuthService();

  User? get currentUser => supabase.auth.currentUser;

  Stream<AuthState> get onAuthStateChange => supabase.auth.onAuthStateChange;

  Future<bool> signUp({
    required String email,
    required String password,
    required SignUpDetails details,
  }) async {
    final response = await supabase.auth.signUp(
      email: email,
      password: password,
      data: {'birthdate': details.birthdate},
    );
    if (response.session == null) return false;

    await const ProfileService().updateUserProfile(
      fullName: details.fullName,
      username: details.username,
      gender: details.gender,
      birthdate: details.birthdate,
      bio: '',
    );
    return true;
  }

  Future<void> signIn({required String email, required String password}) async {
    await supabase.auth.signInWithPassword(email: email, password: password);
  }

  Future<void> signOut() => supabase.auth.signOut();
}

import 'package:datingappflutter/config/env.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> initializeSupabase() async {
  if (Env.supabaseUrl.isEmpty || Env.supabaseKey.isEmpty) {
    throw StateError('Missing Supabase keys.');
  }
  await Supabase.initialize(
    url: Env.supabaseUrl,
    publishableKey: Env.supabaseKey,
  );
}

SupabaseClient get supabase => Supabase.instance.client;

String get currentUserId {
  final user = supabase.auth.currentUser;
  if (user == null) throw StateError('User is not logged in');
  return user.id;
}

import 'package:datingappflutter/config/environment.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> initializeSupabase() async {
  if (Environment.supabaseUrl.isEmpty ||
      Environment.supabasePublishableKey.isEmpty) {
    throw StateError('Missing Supabase keys.');
  }
  await Supabase.initialize(
    url: Environment.supabaseUrl,
    publishableKey: Environment.supabasePublishableKey,
  );
}

SupabaseClient get supabase => Supabase.instance.client;

String get currentUserId {
  final user = supabase.auth.currentUser;
  if (user == null) throw StateError('User is not logged in');
  return user.id;
}

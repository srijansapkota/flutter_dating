class Env {
  Env._();

  static const supabaseUrl = String.fromEnvironment('NEXT_PUBLIC_SUPABASE_URL');
  static const supabaseKey = String.fromEnvironment(
    'NEXT_PUBLIC_SUPABASE_PUBLISHABLE_DEFAULT_KEY',
  );
  static const streamApiKey = String.fromEnvironment('STREAM_API_KEY');
}

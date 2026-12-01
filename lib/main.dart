import 'package:datingappflutter/app.dart';
import 'package:datingappflutter/core/supabase_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await initializeSupabase();
  } catch (error) {
    runApp(
      MaterialApp(
        home: Scaffold(body: Center(child: Text('Startup failed:\n$error'))),
      ),
    );
    return;
  }
  runApp(const ProviderScope(child: DateYaFateApp()));
}

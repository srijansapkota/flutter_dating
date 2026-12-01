import 'package:datingappflutter/core/theme/app_theme.dart';
import 'package:datingappflutter/features/auth/screens/auth_gate.dart';
import 'package:flutter/material.dart';

class DateYaFateApp extends StatelessWidget {
  const DateYaFateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DateYaFate',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      home: const AuthGate(),
    );
  }
}

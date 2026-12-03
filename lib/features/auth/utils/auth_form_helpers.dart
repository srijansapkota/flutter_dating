import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

FormFieldValidator<String> requiredField(String message) {
  return (value) => value == null || value.trim().isEmpty ? message : null;
}

String? validateEmail(String? value) {
  if (value == null || value.trim().isEmpty) return 'Email is required';
  if (!value.contains('@')) return 'Enter a valid email';
  return null;
}

String authErrorMessage(Object error) {
  return error is AuthException
      ? error.message
      : 'An unexpected error occurred';
}

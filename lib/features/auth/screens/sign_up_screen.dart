import 'package:datingappflutter/common/utils/calculate_age.dart';
import 'package:datingappflutter/features/auth/models/sign_up_details.dart';
import 'package:datingappflutter/features/auth/providers/sign_up_provider.dart';
import 'package:datingappflutter/features/auth/utils/auth_form_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SignUpScreen extends ConsumerStatefulWidget {
  const SignUpScreen({super.key});

  @override
  ConsumerState<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends ConsumerState<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _fullNameController = TextEditingController();
  final _usernameController = TextEditingController();
  final _birthdateController = TextEditingController();

  String? _gender;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _fullNameController.dispose();
    _usernameController.dispose();
    _birthdateController.dispose();
    super.dispose();
  }

  Future<void> _handleSubmit() async {
    if (!_formKey.currentState!.validate()) return;

    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    final birthdate = _birthdateController.text.trim();

    if (isUnderage(birthdate)) {
      messenger.showSnackBar(const SnackBar(content: Text(underageMessage)));
      return;
    }

    final outcome = await ref
        .read(signUpProvider.notifier)
        .submit(
          email: _emailController.text.trim(),
          password: _passwordController.text,
          details: SignUpDetails(
            fullName: _fullNameController.text.trim(),
            username: _usernameController.text.trim(),
            gender: _gender!,
            birthdate: birthdate,
          ),
        );

    if (outcome == SignUpOutcome.failed) return;

    if (outcome == SignUpOutcome.confirmEmail) {
      messenger.showSnackBar(
        const SnackBar(
          content: Text('Please check your email for a confirmation link'),
        ),
      );
    }

    navigator.popUntil((route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    final formState = ref.watch(signUpProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Create Your Account')),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(32),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 400),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    TextFormField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      autofillHints: const [AutofillHints.email],
                      decoration: const InputDecoration(
                        labelText: 'Email',
                        hintText: 'roshan@example.com',
                      ),
                      validator: validateEmail,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _passwordController,
                      obscureText: true,
                      autofillHints: const [AutofillHints.newPassword],
                      decoration: const InputDecoration(
                        labelText: 'Password',
                        hintText: 'Choose a password',
                      ),
                      validator: requiredField('Password is required'),
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _fullNameController,
                      decoration: const InputDecoration(labelText: 'Full Name'),
                      validator: requiredField('Please enter your full name'),
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _usernameController,
                      decoration: const InputDecoration(
                        labelText: 'Username',
                        prefixText: '@',
                      ),
                      validator: requiredField('Please enter a username'),
                    ),
                    const SizedBox(height: 16),
                    DropdownButtonFormField<String>(
                      initialValue: _gender,
                      decoration: const InputDecoration(labelText: 'Gender'),
                      items: const [
                        DropdownMenuItem(value: 'male', child: Text('Male')),
                        DropdownMenuItem(
                          value: 'female',
                          child: Text('Female'),
                        ),
                      ],
                      onChanged: formState.isLoading
                          ? null
                          : (value) => setState(() => _gender = value),
                      validator: (value) =>
                          value == null ? 'Please select your gender' : null,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _birthdateController,
                      keyboardType: TextInputType.datetime,
                      decoration: const InputDecoration(
                        labelText: 'Birthdate',
                        hintText: 'YYYY-MM-DD',
                      ),
                      validator: (value) =>
                          value == null ||
                              DateTime.tryParse(value.trim()) == null
                          ? 'Use the format YYYY-MM-DD'
                          : null,
                    ),
                    if (formState.error != null) ...[
                      const SizedBox(height: 16),
                      Text(
                        formState.error!,
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.error,
                          fontSize: 13,
                        ),
                      ),
                    ],
                    const SizedBox(height: 24),
                    ElevatedButton(
                      onPressed: formState.isLoading ? null : _handleSubmit,
                      child: formState.isLoading
                          ? const SizedBox(
                              height: 18,
                              width: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : const Text('Sign Up'),
                    ),
                    const SizedBox(height: 16),
                    TextButton(
                      onPressed: formState.isLoading
                          ? null
                          : () => Navigator.of(context).pop(),
                      child: const Text('Already have an account? Sign in'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

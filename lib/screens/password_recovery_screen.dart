import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../theme/app_design.dart';

class PasswordRecoveryScreen extends StatefulWidget {
  static const route = '/recover-password';
  const PasswordRecoveryScreen({super.key});

  @override
  State<PasswordRecoveryScreen> createState() => _PasswordRecoveryScreenState();
}

class _PasswordRecoveryScreenState extends State<PasswordRecoveryScreen> {
  final email = TextEditingController();
  bool sent = false;

  Future<void> submit() async {
    try {
      await AuthService().recoverPassword(email.text.trim());
      setState(() => sent = true);
    } catch (error) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Could not send reset email: $error')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Password recovery')),
      body: GradientShell(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const Center(child: TargetMark(size: 70)),
            const SizedBox(height: 20),
            Text('Recover your account', textAlign: TextAlign.center, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
            const SizedBox(height: 12),
            Text(sent ? 'If this email exists, Firebase will send password reset instructions.' : 'Enter your email and FocusBuddy will request a reset email from Firebase.', textAlign: TextAlign.center),
            const SizedBox(height: 24),
            TextField(controller: email, decoration: const InputDecoration(labelText: 'Email'), keyboardType: TextInputType.emailAddress),
            const SizedBox(height: 24),
            FilledButton(onPressed: submit, child: const Text('Send recovery email')),
          ],
        ),
      ),
    );
  }
}

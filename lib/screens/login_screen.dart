import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../theme/app_design.dart';
import 'dashboard_screen.dart';
import 'password_recovery_screen.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  static const route = '/login';
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final email = TextEditingController();
  final password = TextEditingController();
  bool loading = false;

  Future<void> submit() async {
    setState(() => loading = true);
    try {
      await AuthService().login(email.text.trim(), password.text);
      if (mounted) Navigator.pushReplacementNamed(context, DashboardScreen.route);
    } catch (error) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Login failed: $error')));
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Log in')),
      body: GradientShell(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const Center(child: TargetMark(size: 76, showText: true)),
            const SizedBox(height: 28),
            TextField(controller: email, decoration: const InputDecoration(labelText: 'Email'), keyboardType: TextInputType.emailAddress),
            const SizedBox(height: 12),
            TextField(controller: password, decoration: const InputDecoration(labelText: 'Password'), obscureText: true),
            const SizedBox(height: 24),
            FilledButton(onPressed: loading ? null : submit, child: Text(loading ? 'Signing in...' : 'Log in')),
            TextButton(onPressed: () => Navigator.pushNamed(context, PasswordRecoveryScreen.route), child: const Text('Forgot password?')),
            TextButton(onPressed: () => Navigator.pushNamed(context, RegisterScreen.route), child: const Text('Create account')),
            TextButton(onPressed: () => Navigator.pushReplacementNamed(context, DashboardScreen.route), child: const Text('Continue offline')),
          ],
        ),
      ),
    );
  }
}

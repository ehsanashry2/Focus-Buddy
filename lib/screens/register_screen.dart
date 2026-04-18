import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../theme/app_design.dart';
import 'dashboard_screen.dart';
import 'login_screen.dart';

class RegisterScreen extends StatefulWidget {
  static const route = '/register';
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final email = TextEditingController();
  final password = TextEditingController();
  bool loading = false;

  Future<void> submit() async {
    if (password.text.length < 6) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Password must be at least 6 characters')));
      return;
    }
    setState(() => loading = true);
    try {
      await AuthService().register(email.text.trim(), password.text);
      if (mounted) Navigator.pushReplacementNamed(context, DashboardScreen.route);
    } catch (error) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Registration failed: $error')));
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create account')),
      body: GradientShell(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const Center(child: TargetMark(size: 72)),
            const SizedBox(height: 20),
            Text('Build a study space that follows your goals.', textAlign: TextAlign.center, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
            const SizedBox(height: 24),
            TextField(controller: email, decoration: const InputDecoration(labelText: 'Email'), keyboardType: TextInputType.emailAddress),
            const SizedBox(height: 12),
            TextField(controller: password, decoration: const InputDecoration(labelText: 'Password'), obscureText: true),
            const SizedBox(height: 24),
            FilledButton(onPressed: loading ? null : submit, child: Text(loading ? 'Creating...' : 'Create account')),
            TextButton(onPressed: () => Navigator.pushReplacementNamed(context, LoginScreen.route), child: const Text('Already have an account?')),
          ],
        ),
      ),
    );
  }
}

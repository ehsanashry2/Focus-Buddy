import 'package:flutter/material.dart';
import '../theme/app_design.dart';
import 'dashboard_screen.dart';
import 'login_screen.dart';
import 'register_screen.dart';

class OnboardingScreen extends StatelessWidget {
  static const route = '/onboarding';
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GradientShell(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Spacer(),
                const TargetMark(size: 96),
                const SizedBox(height: 28),
                Text('FocusBuddy', textAlign: TextAlign.center, style: Theme.of(context).textTheme.displaySmall?.copyWith(fontWeight: FontWeight.w900)),
                const SizedBox(height: 10),
                Text('Smart study planning with Pomodoro focus, goals, reminders, and healthy breaks.', textAlign: TextAlign.center, style: Theme.of(context).textTheme.titleMedium),
                const Spacer(),
                FilledButton(onPressed: () => Navigator.pushNamed(context, RegisterScreen.route), child: const Text('Create account')),
                const SizedBox(height: 10),
                OutlinedButton(onPressed: () => Navigator.pushNamed(context, LoginScreen.route), child: const Text('Log in')),
                TextButton(onPressed: () => Navigator.pushReplacementNamed(context, DashboardScreen.route), child: const Text('Continue offline')),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

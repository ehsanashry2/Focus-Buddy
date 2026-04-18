import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../theme/app_design.dart';
import '../widgets/app_bottom_nav.dart';
import '../widgets/app_nav_drawer.dart';
import 'onboarding_screen.dart';

class ProfileScreen extends StatelessWidget {
  static const route = '/profile';
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = Firebase.apps.isEmpty ? null : AuthService().currentUser;
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      drawer: const AppNavDrawer(),
      bottomNavigationBar: const AppBottomNav(currentRoute: ProfileScreen.route),
      body: GradientShell(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const Center(child: TargetMark(size: 72, showText: true)),
            const SizedBox(height: 24),
            Text('Account', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w900)),
            const SizedBox(height: 16),
            Text(user?.email ?? 'Offline mode'),
            const SizedBox(height: 24),
            FilledButton.tonal(
              onPressed: () async {
                await AuthService().logout();
                if (context.mounted) Navigator.pushNamedAndRemoveUntil(context, OnboardingScreen.route, (route) => false);
              },
              child: const Text('Log out'),
            ),
          ],
        ),
      ),
    );
  }
}

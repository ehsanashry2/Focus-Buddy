import 'package:flutter/material.dart';
import '../screens/dashboard_screen.dart';
import '../screens/goals_screen.dart';
import '../screens/pomodoro_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/reminders_screen.dart';
import '../screens/reports_screen.dart';
import '../screens/settings_screen.dart';
import '../screens/statistics_screen.dart';
import '../screens/subjects_screen.dart';
import '../theme/app_design.dart';

class AppNavDrawer extends StatelessWidget {
  const AppNavDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final items = <String, String>{
      'Dashboard': DashboardScreen.route,
      'Subjects': SubjectsScreen.route,
      'Goals': GoalsScreen.route,
      'Pomodoro': PomodoroScreen.route,
      'Statistics': StatisticsScreen.route,
      'Reports': ReportsScreen.route,
      'Reminders': RemindersScreen.route,
      'Settings': SettingsScreen.route,
      'Profile': ProfileScreen.route,
    };
    return Drawer(
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(12),
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: const TargetMark(size: 76, showText: true),
            ),
            ...items.entries.map(
              (item) => ListTile(
                title: Text(item.key),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                onTap: () => Navigator.pushReplacementNamed(context, item.value),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../screens/dashboard_screen.dart';
import '../screens/goals_screen.dart';
import '../screens/pomodoro_screen.dart';
import '../screens/settings_screen.dart';
import '../screens/subjects_screen.dart';

class AppBottomNav extends StatelessWidget {
  final String currentRoute;

  const AppBottomNav({super.key, required this.currentRoute});

  @override
  Widget build(BuildContext context) {
    final items = [
      _NavItem('Home', Icons.home_rounded, DashboardScreen.route),
      _NavItem('Subjects', Icons.menu_book_rounded, SubjectsScreen.route),
      _NavItem('Timer', Icons.track_changes_rounded, PomodoroScreen.route),
      _NavItem('Goals', Icons.flag_rounded, GoalsScreen.route),
      _NavItem('Settings', Icons.settings_rounded, SettingsScreen.route),
    ];
    return SafeArea(
      minimum: const EdgeInsets.fromLTRB(14, 0, 14, 12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface.withOpacity(0.9),
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.12), blurRadius: 18, offset: const Offset(0, 8)),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: items.map((item) {
            final active = item.route == currentRoute;
            return InkWell(
              borderRadius: BorderRadius.circular(18),
              onTap: active ? null : () => Navigator.pushReplacementNamed(context, item.route),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                padding: EdgeInsets.symmetric(horizontal: active ? 13 : 9, vertical: 9),
                decoration: BoxDecoration(
                  color: active ? Theme.of(context).colorScheme.primary.withOpacity(0.18) : Colors.transparent,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(item.icon, size: 21, color: active ? Theme.of(context).colorScheme.primary : Theme.of(context).colorScheme.onSurface.withOpacity(0.68)),
                    if (active) ...[
                      const SizedBox(height: 2),
                      Text(item.label, style: Theme.of(context).textTheme.labelSmall?.copyWith(fontWeight: FontWeight.w800)),
                    ],
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}

class _NavItem {
  final String label;
  final IconData icon;
  final String route;

  _NavItem(this.label, this.icon, this.route);
}

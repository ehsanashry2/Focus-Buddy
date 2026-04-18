import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';
import '../theme/app_design.dart';
import '../widgets/app_bottom_nav.dart';
import '../widgets/app_nav_drawer.dart';
import '../widgets/focus_card.dart';
import 'goals_screen.dart';
import 'pomodoro_screen.dart';
import 'subjects_screen.dart';

class DashboardScreen extends StatelessWidget {
  static const route = '/dashboard';
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard')),
      drawer: const AppNavDrawer(),
      bottomNavigationBar: const AppBottomNav(currentRoute: DashboardScreen.route),
      body: GradientShell(
        child: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            const Center(child: TargetMark(size: 54)),
            const SizedBox(height: 10),
            Text('Today\'s focus', textAlign: TextAlign.center, style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w900)),
            const SizedBox(height: 14),
            FocusCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('${state.totalStudyMinutes} minutes studied', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
              const SizedBox(height: 8),
              Text('${state.completedGoals} completed goals and ${state.sessions.length} Pomodoro sessions recorded.'),
            ])),
            const SizedBox(height: 12),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              childAspectRatio: 1.25,
              children: [
                _ActionCard(label: 'Subjects', value: '${state.subjects.length}', route: SubjectsScreen.route),
                _ActionCard(label: 'Goals', value: '${state.goals.length}', route: GoalsScreen.route),
                _ActionCard(label: 'Start timer', value: '${state.settings.focusMinutes} min', route: PomodoroScreen.route),
                _ActionCard(label: 'Due soon', value: '${state.upcomingGoals.length}', route: GoalsScreen.route),
              ],
            ),
            const SizedBox(height: 90),
          ],
        ),
      ),
    );
  }
}

class _ActionCard extends StatelessWidget {
  final String label;
  final String value;
  final String route;

  const _ActionCard({required this.label, required this.value, required this.route});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(24),
      onTap: () => Navigator.pushNamed(context, route),
      child: FocusCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Text(label, style: Theme.of(context).textTheme.titleMedium),
        Text(value, style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w900)),
      ])),
    );
  }
}

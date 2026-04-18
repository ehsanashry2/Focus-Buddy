import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';
import '../theme/app_design.dart';
import '../widgets/app_bottom_nav.dart';
import '../widgets/app_nav_drawer.dart';
import '../widgets/focus_card.dart';

class ReportsScreen extends StatelessWidget {
  static const route = '/reports';
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final now = DateTime.now();
    final weekStart = now.subtract(Duration(days: now.weekday - 1));
    final weekly = state.sessions.where((item) => item.completedAt.isAfter(weekStart)).fold(0, (sum, item) => sum + item.minutes);
    final monthly = state.sessions.where((item) => item.completedAt.month == now.month && item.completedAt.year == now.year).fold(0, (sum, item) => sum + item.minutes);
    return Scaffold(
      appBar: AppBar(title: const Text('Progress Reports')),
      drawer: const AppNavDrawer(),
      bottomNavigationBar: const AppBottomNav(currentRoute: ReportsScreen.route),
      body: GradientShell(
        child: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            FocusCard(child: Text('Weekly study hours\n${(weekly / 60).toStringAsFixed(1)} hours', style: Theme.of(context).textTheme.headlineSmall)),
            FocusCard(child: Text('Monthly study hours\n${(monthly / 60).toStringAsFixed(1)} hours', style: Theme.of(context).textTheme.headlineSmall)),
            FocusCard(child: Text('Completed goals this month\n${state.goals.where((goal) => goal.createdAt.month == now.month).length}', style: Theme.of(context).textTheme.headlineSmall)),
            const SizedBox(height: 12),
            Text('Recent sessions', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
            ...state.sessions.reversed.take(10).map((session) => ListTile(title: Text('${session.minutes} minutes'), subtitle: Text(DateFormat.yMMMd().add_jm().format(session.completedAt)))),
            const SizedBox(height: 90),
          ],
        ),
      ),
    );
  }
}

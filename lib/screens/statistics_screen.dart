import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';
import '../theme/app_design.dart';
import '../widgets/app_bottom_nav.dart';
import '../widgets/app_nav_drawer.dart';
import '../widgets/empty_state.dart';
import '../widgets/focus_card.dart';

class StatisticsScreen extends StatelessWidget {
  static const route = '/statistics';
  const StatisticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    if (state.sessions.isEmpty) {
      return const Scaffold(appBar: _StatsAppBar(), drawer: AppNavDrawer(), bottomNavigationBar: AppBottomNav(currentRoute: StatisticsScreen.route), body: GradientShell(child: EmptyState(title: 'No statistics available', message: 'Complete a Pomodoro session to see progress.')));
    }
    final spots = <FlSpot>[];
    for (var i = 0; i < state.sessions.length; i++) {
      spots.add(FlSpot(i.toDouble(), state.sessions[i].minutes.toDouble()));
    }
    return Scaffold(
      appBar: const _StatsAppBar(),
      drawer: const AppNavDrawer(),
      bottomNavigationBar: const AppBottomNav(currentRoute: StatisticsScreen.route),
      body: GradientShell(
        child: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            FocusCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Total study time', style: Theme.of(context).textTheme.titleMedium),
              Text('${state.totalStudyMinutes} minutes', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w900)),
            ])),
            FocusCard(child: SizedBox(height: 220, child: LineChart(LineChartData(lineBarsData: [LineChartBarData(spots: spots, isCurved: true, barWidth: 4)], titlesData: const FlTitlesData(leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: true)), bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: false))), borderData: FlBorderData(show: false))))),
            FocusCard(child: Text('Completed sessions: ${state.sessions.length}\nCompleted goals: ${state.completedGoals}')),
            const SizedBox(height: 90),
          ],
        ),
      ),
    );
  }
}

class _StatsAppBar extends StatelessWidget implements PreferredSizeWidget {
  const _StatsAppBar();
  @override
  Widget build(BuildContext context) => AppBar(title: const Text('Statistics'));
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

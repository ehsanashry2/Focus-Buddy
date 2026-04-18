import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';
import '../services/notification_service.dart';
import '../theme/app_design.dart';
import '../widgets/app_bottom_nav.dart';
import '../widgets/app_nav_drawer.dart';
import '../widgets/empty_state.dart';

class RemindersScreen extends StatelessWidget {
  static const route = '/reminders';
  const RemindersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final reminders = state.upcomingGoals;
    return Scaffold(
      appBar: AppBar(title: const Text('Goal Reminders')),
      drawer: const AppNavDrawer(),
      bottomNavigationBar: const AppBottomNav(currentRoute: RemindersScreen.route),
      body: GradientShell(
        child: reminders.isEmpty
          ? const EmptyState(title: 'No urgent goals', message: 'Goals due within three days will appear here.')
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: reminders.length,
              itemBuilder: (context, index) {
                final goal = reminders[index];
                return Card(
                  child: ListTile(
                    title: Text(goal.title),
                    subtitle: Text('Due ${DateFormat.yMMMd().format(goal.deadline)}'),
                    trailing: IconButton(icon: const Icon(Icons.notifications_active_outlined), onPressed: () => NotificationService().notifyGoalReminder(goal.title)),
                  ),
                );
              },
            ),
      ),
    );
  }
}

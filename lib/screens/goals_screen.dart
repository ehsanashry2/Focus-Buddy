import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../models/goal.dart';
import '../providers/app_state.dart';
import '../theme/app_design.dart';
import '../widgets/app_bottom_nav.dart';
import '../widgets/app_nav_drawer.dart';
import '../widgets/empty_state.dart';

class GoalsScreen extends StatelessWidget {
  static const route = '/goals';
  const GoalsScreen({super.key});

  Future<void> _showGoalDialog(BuildContext context) async {
    final state = context.read<AppState>();
    if (state.subjects.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Add a subject before creating a goal')));
      return;
    }
    String subjectId = state.subjects.first.id;
    final title = TextEditingController();
    DateTime deadline = DateTime.now().add(const Duration(days: 7));
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('Set study goal'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<String>(
                value: subjectId,
                items: state.subjects.map((subject) => DropdownMenuItem(value: subject.id, child: Text(subject.name))).toList(),
                onChanged: (value) => setState(() => subjectId = value ?? subjectId),
                decoration: const InputDecoration(labelText: 'Subject'),
              ),
              TextField(controller: title, decoration: const InputDecoration(labelText: 'Goal title')),
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: () async {
                  final picked = await showDatePicker(context: context, initialDate: deadline, firstDate: DateTime.now(), lastDate: DateTime.now().add(const Duration(days: 365)));
                  if (picked != null) setState(() => deadline = picked);
                },
                child: Text('Deadline: ${DateFormat.yMMMd().format(deadline)}'),
              ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(dialogContext), child: const Text('Cancel')),
            FilledButton(onPressed: () async {
              try {
                await context.read<AppState>().addGoal(subjectId, title.text, deadline);
                if (dialogContext.mounted) Navigator.pop(dialogContext);
              } catch (error) {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(error.toString())));
              }
            }, child: const Text('Save')),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    return Scaffold(
      appBar: AppBar(title: const Text('Goals')),
      drawer: const AppNavDrawer(),
      bottomNavigationBar: const AppBottomNav(currentRoute: GoalsScreen.route),
      floatingActionButton: FloatingActionButton.extended(onPressed: () => _showGoalDialog(context), label: const Text('Add goal')),
      body: GradientShell(
        child: state.goals.isEmpty
          ? const EmptyState(title: 'No goals yet', message: 'Create specific goals and deadlines for each subject.')
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: state.goals.length,
              itemBuilder: (context, index) {
                final goal = state.goals[index];
                final matches = state.subjects.where((item) => item.id == goal.subjectId);
                final subject = matches.isEmpty ? null : matches.first;
                return Card(
                  child: CheckboxListTile(
                    value: goal.status == GoalStatus.completed,
                    title: Text(goal.title),
                    subtitle: Text('${subject?.name ?? 'Deleted subject'} • Due ${DateFormat.yMMMd().format(goal.deadline)}'),
                    onChanged: (_) => context.read<AppState>().toggleGoal(goal.id),
                    secondary: IconButton(icon: const Icon(Icons.delete_outline), onPressed: () => context.read<AppState>().deleteGoal(goal.id)),
                  ),
                );
              },
            ),
      ),
    );
  }
}

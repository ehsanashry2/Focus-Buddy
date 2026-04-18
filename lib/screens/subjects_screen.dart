import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/subject.dart';
import '../providers/app_state.dart';
import '../theme/app_design.dart';
import '../widgets/app_bottom_nav.dart';
import '../widgets/app_nav_drawer.dart';
import '../widgets/empty_state.dart';
import 'pomodoro_screen.dart';

class SubjectsScreen extends StatelessWidget {
  static const route = '/subjects';
  const SubjectsScreen({super.key});

  Future<void> _showSubjectDialog(BuildContext context, {StudySubject? subject}) async {
    final controller = TextEditingController(text: subject?.name ?? '');
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(subject == null ? 'Add subject' : 'Edit subject'),
        content: TextField(controller: controller, autofocus: true, decoration: const InputDecoration(labelText: 'Subject name')),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialogContext), child: const Text('Cancel')),
          FilledButton(onPressed: () async {
            try {
              final state = context.read<AppState>();
              if (subject == null) {
                await state.addSubject(controller.text);
              } else {
                await state.updateSubject(subject.id, controller.text);
              }
              if (dialogContext.mounted) Navigator.pop(dialogContext);
            } catch (error) {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(error.toString())));
            }
          }, child: const Text('Save')),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    return Scaffold(
      appBar: AppBar(title: const Text('Subjects')),
      drawer: const AppNavDrawer(),
      bottomNavigationBar: const AppBottomNav(currentRoute: SubjectsScreen.route),
      floatingActionButton: FloatingActionButton.extended(onPressed: () => _showSubjectDialog(context), label: const Text('Add subject')),
      body: GradientShell(
        child: state.subjects.isEmpty
          ? const EmptyState(title: 'No subjects available', message: 'Add your first subject to begin planning study sessions.')
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: state.subjects.length,
              itemBuilder: (context, index) {
                final subject = state.subjects[index];
                return Card(
                  child: ListTile(
                    title: Text(subject.name),
                    subtitle: Text('${state.totalMinutesForSubject(subject.id)} minutes studied'),
                    onTap: () => Navigator.pushNamed(context, PomodoroScreen.route, arguments: subject.id),
                    trailing: PopupMenuButton<String>(
                      onSelected: (value) async {
                        if (value == 'edit') _showSubjectDialog(context, subject: subject);
                        if (value == 'delete') await context.read<AppState>().deleteSubject(subject.id);
                      },
                      itemBuilder: (_) => const [
                        PopupMenuItem(value: 'edit', child: Text('Edit')),
                        PopupMenuItem(value: 'delete', child: Text('Delete')),
                      ],
                    ),
                  ),
                );
              },
            ),
      ),
    );
  }
}

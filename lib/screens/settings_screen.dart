import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/app_settings.dart';
import '../providers/app_state.dart';
import '../theme/app_design.dart';
import '../widgets/app_bottom_nav.dart';
import '../widgets/app_nav_drawer.dart';

class SettingsScreen extends StatefulWidget {
  static const route = '/settings';
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late TextEditingController focus;
  late TextEditingController rest;
  late TextEditingController exercise;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final settings = context.read<AppState>().settings;
    focus = TextEditingController(text: settings.focusMinutes.toString());
    rest = TextEditingController(text: settings.breakMinutes.toString());
    exercise = TextEditingController(text: settings.breakExercise);
  }

  Future<void> save() async {
    final current = context.read<AppState>().settings;
    final next = AppSettings(
      focusMinutes: int.tryParse(focus.text) ?? 25,
      breakMinutes: int.tryParse(rest.text) ?? 5,
      notificationsEnabled: current.notificationsEnabled,
      darkMode: current.darkMode,
      breakExercise: exercise.text.trim().isEmpty ? 'Eye rest and neck stretch' : exercise.text.trim(),
    );
    await context.read<AppState>().updateSettings(next);
    if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Settings saved')));
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      drawer: const AppNavDrawer(),
      bottomNavigationBar: const AppBottomNav(currentRoute: SettingsScreen.route),
      body: GradientShell(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            TextField(controller: focus, decoration: const InputDecoration(labelText: 'Focus duration minutes'), keyboardType: TextInputType.number),
            const SizedBox(height: 12),
            TextField(controller: rest, decoration: const InputDecoration(labelText: 'Break duration minutes'), keyboardType: TextInputType.number),
            const SizedBox(height: 12),
            TextField(controller: exercise, decoration: const InputDecoration(labelText: 'Break exercise')),
            SwitchListTile(title: const Text('Notifications'), value: state.settings.notificationsEnabled, onChanged: (value) => state.updateSettings(state.settings.copyWith(notificationsEnabled: value))),
            SwitchListTile(title: const Text('Dark mode'), value: state.settings.darkMode, onChanged: (value) => state.updateSettings(state.settings.copyWith(darkMode: value))),
            const SizedBox(height: 16),
            FilledButton(onPressed: save, child: const Text('Save settings')),
            OutlinedButton(onPressed: () => state.syncNow(), child: const Text('Sync now')),
            const SizedBox(height: 90),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/subject.dart';
import '../providers/app_state.dart';
import '../providers/pomodoro_controller.dart';
import '../services/notification_service.dart';
import '../theme/app_design.dart';
import '../widgets/app_bottom_nav.dart';
import '../widgets/app_nav_drawer.dart';
import 'break_screen.dart';

class PomodoroScreen extends StatelessWidget {
  static const route = '/pomodoro';
  const PomodoroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final timer = context.watch<PomodoroController>();
    final selectedFromRoute = ModalRoute.of(context)?.settings.arguments as String?;
    final selectedSubjectId = selectedFromRoute ?? (state.subjects.isNotEmpty ? state.subjects.first.id : null);
    final List<StudySubject> matches = selectedSubjectId == null ? [] : state.subjects.where((item) => item.id == selectedSubjectId).toList();
    final subject = matches.isEmpty ? null : matches.first;
    final minutes = timer.isBreak ? state.settings.breakMinutes : state.settings.focusMinutes;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      timer.configure(focusMinutes: state.settings.focusMinutes, breakMinutes: state.settings.breakMinutes);
    });
    final remaining = Duration(seconds: timer.remainingSeconds);
    final text = '${remaining.inMinutes.remainder(60).toString().padLeft(2, '0')}:${remaining.inSeconds.remainder(60).toString().padLeft(2, '0')}';

    return Scaffold(
      appBar: AppBar(title: const Text('Pomodoro Timer')),
      drawer: const AppNavDrawer(),
      bottomNavigationBar: const AppBottomNav(currentRoute: PomodoroScreen.route),
      body: GradientShell(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            Text(timer.isBreak ? 'Break session' : 'Focus session', textAlign: TextAlign.center, style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w900)),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: selectedSubjectId,
              hint: const Text('Choose subject'),
              items: state.subjects.map((subject) => DropdownMenuItem(value: subject.id, child: Text(subject.name))).toList(),
              onChanged: (value) => Navigator.pushReplacementNamed(context, PomodoroScreen.route, arguments: value),
            ),
            const SizedBox(height: 28),
            Center(
              child: Container(
                width: 230,
                height: 230,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(colors: [Theme.of(context).colorScheme.primary.withOpacity(0.9), AppDesign.primaryDeep]),
                  boxShadow: [BoxShadow(color: Theme.of(context).colorScheme.primary.withOpacity(0.35), blurRadius: 32, spreadRadius: 6)],
                ),
                child: Center(child: Text(text, style: Theme.of(context).textTheme.displayMedium?.copyWith(color: Colors.white, fontWeight: FontWeight.w900))),
              ),
            ),
            const SizedBox(height: 12),
            Center(child: Text(subject == null ? 'No subject selected' : subject.name, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800))),
            const SizedBox(height: 28),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              alignment: WrapAlignment.center,
              children: [
                FilledButton(
                  onPressed: selectedSubjectId == null ? null : () {
                    timer.start(
                      focusMinutes: state.settings.focusMinutes,
                      breakMinutes: state.settings.breakMinutes,
                      onComplete: () async {
                        if (!timer.isBreak) {
                          await state.recordSession(selectedSubjectId, state.settings.focusMinutes);
                          if (state.settings.notificationsEnabled) await NotificationService().notifySessionEnded(breakTime: false);
                          if (context.mounted) Navigator.push(context, MaterialPageRoute(builder: (_) => const BreakScreen()));
                        } else if (state.settings.notificationsEnabled) {
                          await NotificationService().notifySessionEnded(breakTime: true);
                        }
                      },
                    );
                  },
                  child: Text(timer.isRunning ? 'Running' : 'Start'),
                ),
                OutlinedButton(onPressed: timer.isRunning ? timer.pause : null, child: const Text('Pause')),
                OutlinedButton(onPressed: () => timer.reset(minutes), child: const Text('Reset')),
                TextButton(onPressed: () => timer.switchMode(breakMode: !timer.isBreak, minutes: timer.isBreak ? state.settings.focusMinutes : state.settings.breakMinutes), child: Text(timer.isBreak ? 'Focus mode' : 'Break mode')),
              ],
            ),
            const SizedBox(height: 90),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';
import '../providers/pomodoro_controller.dart';
import '../theme/app_design.dart';
import 'pomodoro_screen.dart';

class BreakScreen extends StatelessWidget {
  static const route = '/break';
  const BreakScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<AppState>().settings;
    final timer = context.read<PomodoroController>();
    return Scaffold(
      appBar: AppBar(title: const Text('Break Time')),
      body: GradientShell(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const TargetMark(size: 72),
              const SizedBox(height: 22),
              Text('Reset before the next round', textAlign: TextAlign.center, style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w900)),
              const SizedBox(height: 16),
              Text(settings.breakExercise, textAlign: TextAlign.center, style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 16),
              const Text('Try looking away from the screen, rolling your shoulders slowly, and breathing deeply for one minute.', textAlign: TextAlign.center),
              const Spacer(),
              FilledButton(
                onPressed: () {
                  timer.switchMode(breakMode: true, minutes: settings.breakMinutes);
                  Navigator.pushReplacementNamed(context, PomodoroScreen.route);
                },
                child: Text('Start ${settings.breakMinutes} minute break'),
              ),
              TextButton(
                onPressed: () {
                  timer.switchMode(breakMode: false, minutes: settings.focusMinutes);
                  Navigator.pushReplacementNamed(context, PomodoroScreen.route);
                },
                child: const Text('Skip break'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

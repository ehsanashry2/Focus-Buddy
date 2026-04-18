import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'firebase_options.dart';
import 'providers/app_state.dart';
import 'providers/pomodoro_controller.dart';
import 'screens/dashboard_screen.dart';
import 'screens/break_screen.dart';
import 'screens/goals_screen.dart';
import 'screens/login_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/password_recovery_screen.dart';
import 'screens/pomodoro_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/register_screen.dart';
import 'screens/reminders_screen.dart';
import 'screens/reports_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/splash_screen.dart';
import 'screens/statistics_screen.dart';
import 'screens/subjects_screen.dart';
import 'services/firestore_sync_service.dart';
import 'services/local_storage_service.dart';
import 'services/notification_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await FirestoreSyncService().configureOfflinePersistence();
  await LocalStorageService().init();
  await NotificationService().init();
  runApp(const FocusBuddyApp());
}

class FocusBuddyApp extends StatelessWidget {
  const FocusBuddyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => AppState(
            localStorage: LocalStorageService(),
            syncService: FirestoreSyncService(),
          )..initialize(),
        ),
        ChangeNotifierProvider(create: (_) => PomodoroController()),
      ],
      child: Consumer<AppState>(
        builder: (context, state, _) {
          final seed = const Color(0xFF4F7C73);
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'FocusBuddy',
            themeMode: state.settings.darkMode ? ThemeMode.dark : ThemeMode.light,
            theme: ThemeData(
              useMaterial3: true,
              colorScheme: ColorScheme.fromSeed(seedColor: seed, brightness: Brightness.light),
              scaffoldBackgroundColor: const Color(0xFFF7F4EE),
            ),
            darkTheme: ThemeData(
              useMaterial3: true,
              colorScheme: ColorScheme.fromSeed(seedColor: seed, brightness: Brightness.dark),
            ),
            initialRoute: SplashScreen.route,
            routes: {
              SplashScreen.route: (_) => const SplashScreen(),
              OnboardingScreen.route: (_) => const OnboardingScreen(),
              LoginScreen.route: (_) => const LoginScreen(),
              RegisterScreen.route: (_) => const RegisterScreen(),
              PasswordRecoveryScreen.route: (_) => const PasswordRecoveryScreen(),
              DashboardScreen.route: (_) => const DashboardScreen(),
              BreakScreen.route: (_) => const BreakScreen(),
              SubjectsScreen.route: (_) => const SubjectsScreen(),
              GoalsScreen.route: (_) => const GoalsScreen(),
              PomodoroScreen.route: (_) => const PomodoroScreen(),
              StatisticsScreen.route: (_) => const StatisticsScreen(),
              ReportsScreen.route: (_) => const ReportsScreen(),
              RemindersScreen.route: (_) => const RemindersScreen(),
              SettingsScreen.route: (_) => const SettingsScreen(),
              ProfileScreen.route: (_) => const ProfileScreen(),
            },
          );
        },
      ),
    );
  }
}

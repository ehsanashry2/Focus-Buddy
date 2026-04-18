import 'package:flutter/material.dart';

class AppDesign {
  static const lightBackground = Color(0xFFBFE0F8);
  static const lightPanel = Color(0xFFD9EDFC);
  static const lightPanelStrong = Color(0xFF91BFE7);
  static const primary = Color(0xFF3C82D9);
  static const primaryDeep = Color(0xFF284A78);
  static const darkBackground = Color(0xFF162233);
  static const darkPanel = Color(0xFF22334A);
  static const darkPanelStrong = Color(0xFF315B87);
  static const accent = Color(0xFFF39A2E);
  static const warning = Color(0xFFE65364);
  static const success = Color(0xFF73D39B);

  static LinearGradient lightGradient = const LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFE8F6FF), Color(0xFFB6DDF7), Color(0xFF91BFE7)],
  );

  static LinearGradient darkGradient = const LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF111A29), Color(0xFF1D2B3F), Color(0xFF263B57)],
  );

  static ThemeData lightTheme() {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: lightBackground,
      colorScheme: ColorScheme.fromSeed(seedColor: primary, brightness: Brightness.light).copyWith(
        primary: primary,
        secondary: accent,
        surface: lightPanel,
        surfaceContainerHighest: const Color(0xFFCFE8FA),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        foregroundColor: primaryDeep,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white.withOpacity(0.7),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(18), borderSide: BorderSide.none),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: primaryDeep,
          side: const BorderSide(color: primary, width: 1.4),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: lightPanel.withOpacity(0.82),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      ),
    );
  }

  static ThemeData darkTheme() {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: darkBackground,
      colorScheme: ColorScheme.fromSeed(seedColor: primary, brightness: Brightness.dark).copyWith(
        primary: const Color(0xFF6EA7EF),
        secondary: accent,
        surface: darkPanel,
        surfaceContainerHighest: const Color(0xFF263A54),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: darkPanel.withOpacity(0.86),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(18), borderSide: BorderSide.none),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: const Color(0xFF5E9AEA),
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: Color(0xFF6EA7EF), width: 1.4),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: darkPanel.withOpacity(0.88),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      ),
    );
  }
}

class TargetMark extends StatelessWidget {
  final double size;
  final bool showText;

  const TargetMark({super.key, this.size = 72, this.showText = false});

  @override
  Widget build(BuildContext context) {
    final textColor = Theme.of(context).colorScheme.onSurface;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: size,
          height: size,
          child: CustomPaint(painter: _TargetPainter()),
        ),
        if (showText) ...[
          const SizedBox(height: 12),
          Text('FocusBuddy', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900, color: textColor)),
          Text('Study smarter', style: Theme.of(context).textTheme.bodySmall?.copyWith(color: textColor.withOpacity(0.72))),
        ],
      ],
    );
  }
}

class _TargetPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final orange = Paint()..color = AppDesign.accent;
    final blue = Paint()..color = AppDesign.primaryDeep;
    final white = Paint()..color = const Color(0xFFFFF7E9);
    canvas.drawCircle(center, size.width * 0.44, orange);
    canvas.drawCircle(center, size.width * 0.33, white);
    canvas.drawCircle(center, size.width * 0.24, orange);
    canvas.drawCircle(center, size.width * 0.13, white);
    canvas.drawCircle(center, size.width * 0.06, blue);
    final arrow = Paint()
      ..color = Colors.blue
      ..strokeWidth = size.width * 0.05
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(Offset(size.width * 0.56, size.height * 0.44), Offset(size.width * 0.88, size.height * 0.15), arrow);
    canvas.drawLine(Offset(size.width * 0.88, size.height * 0.15), Offset(size.width * 0.77, size.height * 0.17), arrow);
    canvas.drawLine(Offset(size.width * 0.88, size.height * 0.15), Offset(size.width * 0.86, size.height * 0.27), arrow);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class GradientShell extends StatelessWidget {
  final Widget child;
  const GradientShell({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      decoration: BoxDecoration(gradient: isDark ? AppDesign.darkGradient : AppDesign.lightGradient),
      child: child,
    );
  }
}

import 'package:flutter/material.dart';
import '../theme/app_design.dart';

class FocusCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;

  const FocusCard({super.key, required this.child, this.padding = const EdgeInsets.all(18)});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: Theme.of(context).colorScheme.surfaceContainerHighest.withOpacity(0.82),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: Theme.of(context).brightness == Brightness.dark ? AppDesign.darkPanelStrong.withOpacity(0.55) : Colors.white.withOpacity(0.55)),
        ),
        child: Padding(padding: padding, child: child),
      ),
    );
  }
}

import 'package:flutter/material.dart';

/// Central theme helpers for VictorKit.
class VictorTheme extends InheritedWidget {
  const VictorTheme({
    super.key,
    required this.brightness,
    required this.primaryColor,
    required super.child,
  });

  final Brightness brightness;
  final Color primaryColor;

  ColorScheme get colorScheme =>
      ColorScheme.fromSeed(seedColor: primaryColor, brightness: brightness);

  static VictorTheme of(BuildContext context) {
    final value = context.dependOnInheritedWidgetOfExactType<VictorTheme>();
    final theme = Theme.of(context);
    return value ??
        VictorTheme(
          brightness: theme.brightness,
          primaryColor: theme.colorScheme.primary,
          child: const SizedBox.shrink(),
        );
  }

  @override
  bool updateShouldNotify(VictorTheme old) =>
      brightness != old.brightness || primaryColor != old.primaryColor;
}

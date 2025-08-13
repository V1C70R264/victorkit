import 'package:flutter/material.dart';

/// Small helpers for internal responsiveness per component.
class VictorResponsive {
  VictorResponsive._();

  static double scaled(
    BuildContext context, {
    required double base,
    double min = 0,
    double? max,
  }) {
    final shortest = MediaQuery.sizeOf(context).shortestSide;
    // Scale relative to a 375pt reference (iPhone X logical width)
    final scale = (shortest / 375.0).clamp(0.8, 1.4);
    double value = base * scale;
    if (value < min) value = min;
    if (max != null && value > max) value = max;
    return value;
  }

  static EdgeInsetsGeometry padding(
    BuildContext context, {
    double base = 16,
    double verticalFactor = 1,
    double horizontalFactor = 1,
  }) {
    final p = scaled(context, base: base);
    return EdgeInsets.symmetric(
      vertical: p * verticalFactor,
      horizontal: p * horizontalFactor,
    );
  }

  static double iconSize(BuildContext context, {double base = 20}) =>
      scaled(context, base: base, min: 16, max: 28);
  static double radius(BuildContext context, {double base = 12}) =>
      scaled(context, base: base, min: 8, max: 24);
  static double font(BuildContext context, {double base = 14}) =>
      scaled(context, base: base, min: 12, max: 20);
}

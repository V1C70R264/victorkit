import 'dart:io' show Platform;

import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

/// Platform and theming helpers for adaptive widgets.
class VictorPlatform {
  VictorPlatform._();

  static TargetPlatform get targetPlatform => defaultTargetPlatform;

  static bool get isWeb => kIsWeb;
  static bool get isIOS =>
      !kIsWeb &&
      (Platform.isIOS ||
          targetPlatform == TargetPlatform.iOS ||
          targetPlatform == TargetPlatform.macOS);
  static bool get isAndroid =>
      !kIsWeb &&
      (Platform.isAndroid || targetPlatform == TargetPlatform.android);
  static bool get isDesktop =>
      kIsWeb ||
      targetPlatform == TargetPlatform.macOS ||
      targetPlatform == TargetPlatform.windows ||
      targetPlatform == TargetPlatform.linux;
}

T adaptive<T>({
  required BuildContext context,
  required T material,
  required T cupertino,
}) {
  final platform = Theme.of(context).platform;
  if (platform == TargetPlatform.iOS || platform == TargetPlatform.macOS) {
    return cupertino;
  }
  return material;
}

/// Adaptive text style resolver that respects platform typography and text scale.
TextStyle adaptiveTextStyle(
  BuildContext context, {
  double? fontSize,
  FontWeight? fontWeight,
  Color? color,
}) {
  final theme = Theme.of(context);
  final base = theme.textTheme.bodyMedium ?? const TextStyle();
  return base.copyWith(
    fontSize: fontSize != null
        ? fontSize * MediaQuery.of(context).textScaleFactor
        : null,
    fontWeight: fontWeight,
    color: color ?? theme.colorScheme.onSurface,
  );
}

/// Common rounded shapes and shadows
class VictorShapes {
  VictorShapes._();
  static const BorderRadius smallRadius = BorderRadius.all(Radius.circular(8));
  static const BorderRadius mediumRadius = BorderRadius.all(
    Radius.circular(12),
  );
  static const BorderRadius largeRadius = BorderRadius.all(Radius.circular(20));

  static List<BoxShadow> elevation1(Color color) => [
    BoxShadow(
      color: color.withOpacity(0.06),
      blurRadius: 10,
      spreadRadius: 0,
      offset: const Offset(0, 4),
    ),
  ];
  static List<BoxShadow> elevation2(Color color) => [
    BoxShadow(
      color: color.withOpacity(0.08),
      blurRadius: 16,
      spreadRadius: 0,
      offset: const Offset(0, 8),
    ),
  ];
}

/// Motion durations and curves for smooth animations
class VictorMotion {
  VictorMotion._();
  static const Duration fast = Duration(milliseconds: 120);
  static const Duration normal = Duration(milliseconds: 220);
  static const Duration slow = Duration(milliseconds: 350);

  static const Curve easeOut = Curves.easeOutCubic;
  static const Curve easeInOut = Curves.easeInOutCubic;
}

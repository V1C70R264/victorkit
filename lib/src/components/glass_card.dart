import 'dart:ui';

import 'package:flutter/material.dart';
import '../foundation/responsive.dart';
import '../foundation/adaptive.dart';

/// Glassmorphic card with subtle blur and adaptive shadows.
///
/// Example:
/// ```dart
/// VictorGlassCard(
///   child: Text('Content'),
/// )
/// ```
class VictorGlassCard extends StatelessWidget {
  const VictorGlassCard({
    super.key,
    required this.child,
    this.backgroundOpacity = 0.12,
    this.blurSigma = 16,
    this.borderRadius,
    this.padding,
    this.borderColor,
  });

  final Widget child;
  final double backgroundOpacity;
  final double blurSigma;
  final double? borderRadius;
  final EdgeInsetsGeometry? padding;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final radius = borderRadius ?? VictorResponsive.radius(context, base: 16);
    final pad = padding ?? VictorResponsive.padding(context);
    final cardColor = theme.colorScheme.surface.withOpacity(backgroundOpacity);
    final borderC = borderColor ?? theme.colorScheme.onSurface.withOpacity(0.08);

    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blurSigma, sigmaY: blurSigma),
        child: Container(
          padding: pad,
          decoration: BoxDecoration(
            color: cardColor,
            border: Border.all(color: borderC, width: 1),
            borderRadius: BorderRadius.circular(radius),
            boxShadow: VictorShapes.elevation1(theme.colorScheme.shadow),
          ),
          child: child,
        ),
      ),
    );
  }
}

class VictorGlassCardPreview extends StatelessWidget {
  const VictorGlassCardPreview({super.key});
  @override
  Widget build(BuildContext context) => Center(
        child: SizedBox(
          width: 320,
          child: VictorGlassCard(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Glass Card', style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 8),
                Text('Beautiful, subtle, and adaptive.'),
              ],
            ),
          ),
        ),
      );
}


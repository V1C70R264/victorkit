import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../foundation/adaptive.dart';
import '../foundation/responsive.dart';

/// Adaptive button with optional icon that switches between Material and Cupertino styles.
///
/// Example:
/// ```dart
/// VictorAdaptiveButton(
///   label: 'Continue',
///   icon: Icons.arrow_forward,
///   onPressed: () {},
/// )
/// ```
class VictorAdaptiveButton extends StatelessWidget {
  const VictorAdaptiveButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.backgroundColor,
    this.foregroundColor,
    this.radius,
    this.padding,
    this.isLoading = false,
    this.enabled = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final double? radius;
  final EdgeInsetsGeometry? padding;
  final bool isLoading;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bg = backgroundColor ?? theme.colorScheme.primary;
    final fg = foregroundColor ?? theme.colorScheme.onPrimary;
    final resolvedPadding = padding ?? VictorResponsive.padding(context, base: 14, verticalFactor: 0.8, horizontalFactor: 1.2);
    final r = radius ?? VictorResponsive.radius(context, base: 12);

    final child = AnimatedSwitcher(
      duration: VictorMotion.fast,
      switchInCurve: VictorMotion.easeOut,
      child: isLoading
          ? SizedBox(
              key: const ValueKey('loading'),
              height: VictorResponsive.iconSize(context, base: 18),
              width: VictorResponsive.iconSize(context, base: 18),
              child: CircularProgressIndicator(strokeWidth: 2, valueColor: AlwaysStoppedAnimation<Color>(fg)),
            )
          : Row(
              key: const ValueKey('content'),
              mainAxisSize: MainAxisSize.min,
              children: [
                if (icon != null) ...[
                  Icon(icon, size: VictorResponsive.iconSize(context), color: fg),
                  SizedBox(width: VictorResponsive.scaled(context, base: 8, min: 6)),
                ],
                Flexible(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: adaptiveTextStyle(context, fontSize: VictorResponsive.font(context, base: 15), fontWeight: FontWeight.w600, color: fg),
                  ),
                ),
              ],
            ),
    );

    final effectiveOnPressed = enabled && !isLoading ? onPressed : null;

    return adaptive(
      context: context,
      material: ElevatedButton(
        onPressed: effectiveOnPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: bg,
          foregroundColor: fg,
          padding: resolvedPadding,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(r)),
          elevation: 0,
        ),
        child: child,
      ),
      cupertino: CupertinoButton(
        onPressed: effectiveOnPressed,
        padding: resolvedPadding,
        color: bg,
        disabledColor: bg.withOpacity(0.5),
        borderRadius: BorderRadius.circular(r),
        child: child,
      ),
    );
  }
}

/// Preview widget for hot-reload visualization.
class VictorAdaptiveButtonPreview extends StatelessWidget {
  const VictorAdaptiveButtonPreview({super.key});

  @override
  Widget build(BuildContext context) => Center(
        child: VictorAdaptiveButton(
          label: 'Primary Action',
          icon: Icons.flash_on,
          onPressed: () {},
        ),
      );
}


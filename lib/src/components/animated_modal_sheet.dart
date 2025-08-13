import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../foundation/adaptive.dart';
import '../foundation/responsive.dart';

typedef VictorSheetBuilder = Widget Function(BuildContext context);

/// Adaptive animated modal sheet.
class VictorAnimatedModalSheet {
  static Future<T?> show<T>({
    required BuildContext context,
    required VictorSheetBuilder builder,
    bool dismissible = true,
    double? cornerRadius,
    Color? barrierColor,
  }) {
    final theme = Theme.of(context);
    final radius = cornerRadius ?? VictorResponsive.radius(context, base: 16);
    final barrier = barrierColor ?? Colors.black.withOpacity(0.3);

    return adaptive(
      context: context,
      material: showModalBottomSheet<T>(
        context: context,
        isScrollControlled: true,
        useSafeArea: true,
        isDismissible: dismissible,
        backgroundColor: theme.colorScheme.surface,
        barrierColor: barrier,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(radius))),
        builder: (ctx) => Padding(
          padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(ctx).bottom),
          child: builder(ctx),
        ),
      ),
      cupertino: showCupertinoModalPopup<T>(
        context: context,
        barrierDismissible: dismissible,
        barrierColor: barrier,
        builder: (ctx) => SafeArea(
          top: false,
          child: AnimatedContainer(
            duration: VictorMotion.normal,
            curve: VictorMotion.easeOut,
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
              borderRadius: BorderRadius.vertical(top: Radius.circular(radius)),
            ),
            padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(ctx).bottom),
            child: builder(ctx),
          ),
        ),
      ),
    );
  }
}

class VictorAnimatedModalSheetPreview extends StatelessWidget {
  const VictorAnimatedModalSheetPreview({super.key});
  @override
  Widget build(BuildContext context) {
    return Center(
      child: ElevatedButton(
        onPressed: () {
          VictorAnimatedModalSheet.show(
            context: context,
            builder: (ctx) => Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Text('Hello from Victor Modal'),
                  SizedBox(height: 12),
                  Text('Drag down or tap outside to dismiss.'),
                ],
              ),
            ),
          );
        },
        child: const Text('Open Sheet'),
      ),
    );
  }
}


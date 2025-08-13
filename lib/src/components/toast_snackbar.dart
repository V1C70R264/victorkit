import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../foundation/adaptive.dart';

enum VictorToastType { info, success, warning, error }

class VictorToast {
  static void show(
    BuildContext context, {
    required String message,
    VictorToastType type = VictorToastType.info,
    Duration duration = const Duration(seconds: 3),
  }) {
    final theme = Theme.of(context);
    final color = switch (type) {
      VictorToastType.info => theme.colorScheme.surfaceContainerHigh,
      VictorToastType.success => Colors.green.withOpacity(0.9),
      VictorToastType.warning => Colors.orange.withOpacity(0.9),
      VictorToastType.error => theme.colorScheme.error.withOpacity(0.95),
    };

    adaptive(
      context: context,
      material: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(message),
            duration: duration,
            backgroundColor: color,
            behavior: SnackBarBehavior.floating,
          ),
        );
        return 0; // dummy value
      }(),
      cupertino: () {
        showCupertinoDialog(
          context: context,
          barrierDismissible: true,
          builder: (ctx) => Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: DecoratedBox(
                decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  child: Text(message, style: const TextStyle(color: Colors.white)),
                ),
              ),
            ),
          ),
        );
        Future.delayed(duration, () => Navigator.of(context, rootNavigator: true).maybePop());
        return 0;
      }(),
    );
  }
}

class VictorToastPreview extends StatelessWidget {
  const VictorToastPreview({super.key});
  @override
  Widget build(BuildContext context) => Center(
        child: ElevatedButton(
          onPressed: () => VictorToast.show(context, message: 'Saved successfully', type: VictorToastType.success),
          child: const Text('Show Toast'),
        ),
      );
}


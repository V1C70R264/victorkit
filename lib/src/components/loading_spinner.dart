import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../foundation/adaptive.dart';
import '../foundation/responsive.dart';

class VictorLoadingSpinner extends StatelessWidget {
  const VictorLoadingSpinner({super.key, this.size, this.color});
  final double? size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final s = size ?? VictorResponsive.iconSize(context, base: 22);
    final c = color ?? theme.colorScheme.primary;
    return SizedBox(
      width: s,
      height: s,
      child: adaptive(
        context: context,
        material: CircularProgressIndicator(strokeWidth: s / 10, valueColor: AlwaysStoppedAnimation<Color>(c)),
        cupertino: CupertinoActivityIndicator(color: c, radius: s / 2.2),
      ),
    );
  }
}

class VictorLoadingSpinnerPreview extends StatelessWidget {
  const VictorLoadingSpinnerPreview({super.key});
  @override
  Widget build(BuildContext context) => const Center(child: VictorLoadingSpinner());
}


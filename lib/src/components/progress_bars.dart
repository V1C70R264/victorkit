import 'package:flutter/material.dart';
import '../foundation/responsive.dart';

class VictorLinearProgress extends StatelessWidget {
  const VictorLinearProgress({super.key, this.value});
  final double? value;
  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(VictorResponsive.radius(context, base: 8)),
      child: LinearProgressIndicator(value: value, minHeight: VictorResponsive.scaled(context, base: 6, min: 4, max: 10)),
    );
  }
}

class VictorCircularProgress extends StatelessWidget {
  const VictorCircularProgress({super.key, this.value, this.size});
  final double? value;
  final double? size;
  @override
  Widget build(BuildContext context) {
    final s = size ?? VictorResponsive.scaled(context, base: 40, min: 24, max: 72);
    return SizedBox(width: s, height: s, child: CircularProgressIndicator(value: value, strokeWidth: s / 10));
  }
}

class VictorProgressPreview extends StatelessWidget {
  const VictorProgressPreview({super.key});
  @override
  Widget build(BuildContext context) => Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            VictorLinearProgress(),
            SizedBox(height: 12),
            VictorCircularProgress(),
          ],
        ),
      );
}


import 'package:flutter/material.dart';
import '../foundation/responsive.dart';

class VictorChip extends StatelessWidget {
  const VictorChip({super.key, required this.label, this.icon, this.color});
  final String label;
  final IconData? icon;
  final Color? color;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bg = color ?? theme.colorScheme.surfaceContainerHighest;
    return Container(
      padding: EdgeInsets.symmetric(
        vertical: VictorResponsive.scaled(context, base: 6, min: 4, max: 10),
        horizontal: VictorResponsive.scaled(context, base: 10, min: 8, max: 16),
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(VictorResponsive.radius(context, base: 999)),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        if (icon != null) ...[
          Icon(icon, size: VictorResponsive.iconSize(context, base: 16)),
          SizedBox(width: VictorResponsive.scaled(context, base: 6)),
        ],
        Text(label, style: theme.textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w600)),
      ]),
    );
  }
}

class VictorChipPreview extends StatelessWidget {
  const VictorChipPreview({super.key});
  @override
  Widget build(BuildContext context) => const Center(child: VictorChip(label: 'Featured', icon: Icons.star_rounded));
}


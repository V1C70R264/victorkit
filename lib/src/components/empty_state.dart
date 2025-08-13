import 'package:flutter/material.dart';
import '../foundation/responsive.dart';

class VictorEmptyState extends StatelessWidget {
  const VictorEmptyState({super.key, required this.title, this.subtitle, this.icon});
  final String title;
  final String? subtitle;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final iconSize = VictorResponsive.scaled(context, base: 64, min: 40, max: 96);
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null)
            Icon(icon, size: iconSize, color: theme.colorScheme.onSurfaceVariant),
          SizedBox(height: VictorResponsive.scaled(context, base: 12)),
          Text(title, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
          if (subtitle != null) ...[
            const SizedBox(height: 8),
            SizedBox(
              width: 420,
              child: Text(
                subtitle!,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class VictorEmptyStatePreview extends StatelessWidget {
  const VictorEmptyStatePreview({super.key});
  @override
  Widget build(BuildContext context) => const Center(
        child: VictorEmptyState(
          title: 'No items yet',
          subtitle: 'Start by adding your first item to see it listed here.',
          icon: Icons.inbox_outlined,
        ),
      );
}


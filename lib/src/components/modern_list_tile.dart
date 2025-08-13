import 'package:flutter/material.dart';
import '../foundation/responsive.dart';
import '../foundation/adaptive.dart';

class VictorListTile extends StatelessWidget {
  const VictorListTile({
    super.key,
    required this.title,
    this.subtitle,
    this.leading,
    this.trailing,
    this.onTap,
  });
  final String title;
  final String? subtitle;
  final Widget? leading;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final pad = VictorResponsive.padding(context, base: 16, verticalFactor: 0.7, horizontalFactor: 1.0);
    final radius = VictorResponsive.radius(context, base: 14);
    final bg = theme.colorScheme.surfaceContainerLowest.withOpacity(0.7);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(radius),
        child: Ink(
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(radius),
            boxShadow: VictorShapes.elevation1(theme.colorScheme.shadow),
          ),
          child: Padding(
            padding: pad,
            child: Row(
              children: [
                if (leading != null) ...[
                  leading!,
                  SizedBox(width: VictorResponsive.scaled(context, base: 12)),
                ],
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
                      if (subtitle != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 2),
                          child: Text(subtitle!, style: theme.textTheme.bodySmall),
                        ),
                    ],
                  ),
                ),
                if (trailing != null) ...[
                  SizedBox(width: VictorResponsive.scaled(context, base: 12)),
                  trailing!,
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class VictorListTilePreview extends StatelessWidget {
  const VictorListTilePreview({super.key});
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.all(16),
        child: VictorListTile(
          leading: const CircleAvatar(child: Icon(Icons.person)),
          title: 'Jane Doe',
          subtitle: 'Product Designer',
          trailing: const Icon(Icons.chevron_right_rounded),
          onTap: () {},
        ),
      );
}


import 'package:flutter/material.dart';
import '../foundation/responsive.dart';

class VictorAppBar extends StatelessWidget implements PreferredSizeWidget {
  const VictorAppBar({
    super.key,
    this.title,
    this.actions,
    this.leading,
    this.centerTitle,
    this.backgroundColor,
  });

  final String? title;
  final List<Widget>? actions;
  final Widget? leading;
  final bool? centerTitle;
  final Color? backgroundColor;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final titleStyle = theme.textTheme.titleMedium?.copyWith(
      fontWeight: FontWeight.w600,
      fontSize: VictorResponsive.font(context, base: 18),
    );
    return AppBar(
      backgroundColor: backgroundColor ?? theme.colorScheme.surface,
      elevation: 0,
      centerTitle: centerTitle ?? true,
      leading: leading,
      title: title != null ? Text(title!, style: titleStyle) : null,
      actions: actions,
    );
  }
}

class VictorAppBarPreview extends StatelessWidget {
  const VictorAppBarPreview({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: const VictorAppBar(title: 'Victor App Bar'), body: const SizedBox());
}


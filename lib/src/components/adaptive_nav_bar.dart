import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../foundation/adaptive.dart';

class VictorNavItem {
  const VictorNavItem({required this.icon, required this.label});
  final IconData icon;
  final String label;
}

/// Adaptive bottom navigation bar: Material on Android/Web, Cupertino on iOS.
class VictorAdaptiveNavBar extends StatelessWidget {
  const VictorAdaptiveNavBar({
    super.key,
    required this.items,
    required this.currentIndex,
    required this.onTap,
    this.backgroundColor,
  });

  final List<VictorNavItem> items;
  final int currentIndex;
  final ValueChanged<int> onTap;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bg = backgroundColor ?? theme.colorScheme.surface;
    return adaptive(
      context: context,
      material: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: onTap,
        backgroundColor: bg,
        type: BottomNavigationBarType.fixed,
        items: [
          for (final item in items)
            BottomNavigationBarItem(icon: Icon(item.icon), label: item.label),
        ],
      ),
      cupertino: CupertinoTabBar(
        currentIndex: currentIndex,
        onTap: onTap,
        backgroundColor: bg,
        items: [
          for (final item in items)
            BottomNavigationBarItem(icon: Icon(item.icon), label: item.label),
        ],
      ),
    );
  }
}

class VictorAdaptiveNavBarPreview extends StatefulWidget {
  const VictorAdaptiveNavBarPreview({super.key});
  @override
  State<VictorAdaptiveNavBarPreview> createState() => _VictorAdaptiveNavBarPreviewState();
}

class _VictorAdaptiveNavBarPreviewState extends State<VictorAdaptiveNavBarPreview> {
  int index = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Text('Tab $index')),
      bottomNavigationBar: VictorAdaptiveNavBar(
        items: const [
          VictorNavItem(icon: Icons.home_outlined, label: 'Home'),
          VictorNavItem(icon: Icons.search, label: 'Search'),
          VictorNavItem(icon: Icons.person_outline, label: 'Profile'),
        ],
        currentIndex: index,
        onTap: (i) => setState(() => index = i),
      ),
    );
  }
}


import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../foundation/adaptive.dart';

class VictorAdaptiveTabBar extends StatelessWidget implements PreferredSizeWidget {
  const VictorAdaptiveTabBar({super.key, required this.tabs, required this.controller});
  final List<Widget> tabs;
  final TabController controller;

  @override
  Size get preferredSize => const Size.fromHeight(kTextTabBarHeight);

  @override
  Widget build(BuildContext context) {
    return adaptive(
      context: context,
      material: TabBar(controller: controller, tabs: tabs),
      cupertino: CupertinoSegmentedControl<int>(
        children: {
          for (int i = 0; i < tabs.length; i++) i: Padding(padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12), child: tabs[i])
        },
        onValueChanged: (i) => controller.index = i,
        groupValue: controller.index,
      ),
    );
  }
}

class VictorAdaptiveTabBarPreview extends StatefulWidget {
  const VictorAdaptiveTabBarPreview({super.key});
  @override
  State<VictorAdaptiveTabBarPreview> createState() => _VictorAdaptiveTabBarPreviewState();
}

class _VictorAdaptiveTabBarPreviewState extends State<VictorAdaptiveTabBarPreview> with SingleTickerProviderStateMixin {
  late TabController controller;
  @override
  void initState() {
    super.initState();
    controller = TabController(length: 3, vsync: this);
  }
  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(bottom: VictorAdaptiveTabBar(controller: controller, tabs: const [Tab(text: 'One'), Tab(text: 'Two'), Tab(text: 'Three')])),
        body: TabBarView(controller: controller, children: const [Center(child: Text('One')), Center(child: Text('Two')), Center(child: Text('Three'))]),
      );
}


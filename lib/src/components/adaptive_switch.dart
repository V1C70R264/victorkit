import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../foundation/adaptive.dart';

class VictorAdaptiveSwitch extends StatelessWidget {
  const VictorAdaptiveSwitch({super.key, required this.value, required this.onChanged});
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return adaptive(
      context: context,
      material: Switch(value: value, onChanged: onChanged),
      cupertino: CupertinoSwitch(value: value, onChanged: onChanged),
    );
  }
}

class VictorAdaptiveSwitchPreview extends StatefulWidget {
  const VictorAdaptiveSwitchPreview({super.key});
  @override
  State<VictorAdaptiveSwitchPreview> createState() => _VictorAdaptiveSwitchPreviewState();
}

class _VictorAdaptiveSwitchPreviewState extends State<VictorAdaptiveSwitchPreview> {
  bool v = true;
  @override
  Widget build(BuildContext context) => Center(child: VictorAdaptiveSwitch(value: v, onChanged: (nv) => setState(() => v = nv)));
}


import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../foundation/adaptive.dart';
import '../foundation/responsive.dart';

class VictorSearchBar extends StatefulWidget {
  const VictorSearchBar({super.key, this.hintText = 'Search', this.onChanged});
  final String hintText;
  final ValueChanged<String>? onChanged;

  @override
  State<VictorSearchBar> createState() => _VictorSearchBarState();
}

class _VictorSearchBarState extends State<VictorSearchBar> {
  final controller = TextEditingController();
  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final radius = VictorResponsive.radius(context, base: 14);
    final iconSize = VictorResponsive.iconSize(context);
    return adaptive(
      context: context,
      material: TextField(
        controller: controller,
        onChanged: widget.onChanged,
        decoration: InputDecoration(
          hintText: widget.hintText,
          prefixIcon: Icon(Icons.search, size: iconSize),
          suffixIcon: controller.text.isEmpty
              ? null
              : IconButton(icon: const Icon(Icons.close), onPressed: () => setState(() => controller.clear())),
          filled: true,
          fillColor: theme.colorScheme.surfaceContainerHighest.withOpacity(0.5),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(radius), borderSide: BorderSide.none),
          contentPadding: VictorResponsive.padding(context, base: 14, verticalFactor: 0.8, horizontalFactor: 1.0),
        ),
      ),
      cupertino: CupertinoSearchTextField(
        controller: controller,
        onChanged: widget.onChanged,
        placeholder: widget.hintText,
      ),
    );
  }
}

class VictorSearchBarPreview extends StatelessWidget {
  const VictorSearchBarPreview({super.key});
  @override
  Widget build(BuildContext context) => const Padding(padding: EdgeInsets.all(16), child: VictorSearchBar());
}


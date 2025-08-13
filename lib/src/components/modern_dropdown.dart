import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../foundation/adaptive.dart';
import '../foundation/responsive.dart';

class VictorDropdown<T> extends StatelessWidget {
  const VictorDropdown({
    super.key,
    required this.items,
    required this.value,
    required this.onChanged,
    this.hint,
  });
  final List<DropdownMenuItem<T>> items;
  final T? value;
  final ValueChanged<T?> onChanged;
  final String? hint;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final radius = VictorResponsive.radius(context);
    return adaptive(
      context: context,
      material: DropdownButtonFormField<T>(
        value: value,
        items: items,
        onChanged: onChanged,
        isExpanded: true,
        decoration: InputDecoration(
          hintText: hint,
          filled: true,
          fillColor: theme.colorScheme.surfaceContainerHighest.withOpacity(0.5),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(radius), borderSide: BorderSide.none),
          contentPadding: VictorResponsive.padding(context, base: 14, verticalFactor: 0.8, horizontalFactor: 1.0),
        ),
      ),
      cupertino: _CupertinoDropdown<T>(items: items, value: value, onChanged: onChanged, hint: hint),
    );
  }
}

class _CupertinoDropdown<T> extends StatelessWidget {
  const _CupertinoDropdown({required this.items, required this.value, required this.onChanged, this.hint});
  final List<DropdownMenuItem<T>> items;
  final T? value;
  final ValueChanged<T?> onChanged;
  final String? hint;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        int selectedIndex = value != null ? items.indexWhere((e) => e.value == value) : 0;
        await showCupertinoModalPopup(
          context: context,
          builder: (ctx) => Container(
            height: 250,
            color: Theme.of(ctx).colorScheme.surface,
            child: Column(
              children: [
                Row(mainAxisAlignment: MainAxisAlignment.end, children: [CupertinoButton(onPressed: () => Navigator.pop(ctx), child: const Text('Done'))]),
                Expanded(
                  child: CupertinoPicker(
                    itemExtent: 40,
                    scrollController: FixedExtentScrollController(initialItem: selectedIndex < 0 ? 0 : selectedIndex),
                    onSelectedItemChanged: (i) {
                      selectedIndex = i;
                      onChanged(items[i].value);
                    },
                    children: items.map((e) => Center(child: e.child)).toList(),
                  ),
                ),
              ],
            ),
          ),
        );
      },
      child: InputDecorator(
        decoration: InputDecoration(hintText: hint, border: InputBorder.none),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(child: value == null ? Text(hint ?? '') : items.firstWhere((e) => e.value == value).child),
            const Icon(CupertinoIcons.chevron_down),
          ],
        ),
      ),
    );
  }
}

class VictorDropdownPreview extends StatefulWidget {
  const VictorDropdownPreview({super.key});
  @override
  State<VictorDropdownPreview> createState() => _VictorDropdownPreviewState();
}

class _VictorDropdownPreviewState extends State<VictorDropdownPreview> {
  String? value = 'one';
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.all(16),
        child: VictorDropdown<String>(
          hint: 'Select',
          value: value,
          onChanged: (v) => setState(() => value = v),
          items: const [
            DropdownMenuItem(value: 'one', child: Text('One')),
            DropdownMenuItem(value: 'two', child: Text('Two')),
            DropdownMenuItem(value: 'three', child: Text('Three')),
          ],
        ),
      );
}


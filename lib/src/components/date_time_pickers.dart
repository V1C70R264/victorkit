import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../foundation/adaptive.dart';

class VictorDatePicker {
  static Future<DateTime?> pickDate(BuildContext context, {DateTime? initialDate, DateTime? firstDate, DateTime? lastDate}) {
    final now = DateTime.now();
    final init = initialDate ?? now;
    return adaptive(
      context: context,
      material: showDatePicker(
        context: context,
        initialDate: init,
        firstDate: firstDate ?? DateTime(now.year - 10),
        lastDate: lastDate ?? DateTime(now.year + 10),
      ),
      cupertino: showCupertinoModalPopup<DateTime>(
        context: context,
        builder: (ctx) {
          DateTime temp = init;
          return _CupertinoPickerSheet(
            child: CupertinoDatePicker(
              initialDateTime: init,
              mode: CupertinoDatePickerMode.date,
              onDateTimeChanged: (d) => temp = d,
            ),
            onDone: () => Navigator.of(ctx).pop(temp),
          );
        },
      ),
    );
  }

  static Future<TimeOfDay?> pickTime(BuildContext context, {TimeOfDay? initialTime}) {
    final init = initialTime ?? TimeOfDay.now();
    return adaptive(
      context: context,
      material: showTimePicker(context: context, initialTime: init),
      cupertino: showCupertinoModalPopup<TimeOfDay>(
        context: context,
        builder: (ctx) {
          DateTime temp = DateTime(0, 1, 1, init.hour, init.minute);
          return _CupertinoPickerSheet(
            child: CupertinoDatePicker(
              initialDateTime: temp,
              mode: CupertinoDatePickerMode.time,
              use24hFormat: true,
              onDateTimeChanged: (d) => temp = d,
            ),
            onDone: () => Navigator.of(ctx).pop(TimeOfDay.fromDateTime(temp)),
          );
        },
      ),
    );
  }
}

class _CupertinoPickerSheet extends StatelessWidget {
  const _CupertinoPickerSheet({required this.child, required this.onDone});
  final Widget child;
  final VoidCallback onDone;
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Theme.of(context).colorScheme.surface,
      height: 250,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              CupertinoButton(onPressed: onDone, child: const Text('Done')),
            ],
          ),
          Expanded(child: child),
        ],
      ),
    );
  }
}

class VictorDateTimePickersPreview extends StatelessWidget {
  const VictorDateTimePickersPreview({super.key});
  @override
  Widget build(BuildContext context) => Center(
        child: Wrap(spacing: 12, children: [
          ElevatedButton(
            onPressed: () async {
              await VictorDatePicker.pickDate(context);
            },
            child: const Text('Pick Date'),
          ),
          ElevatedButton(
            onPressed: () async {
              await VictorDatePicker.pickTime(context);
            },
            child: const Text('Pick Time'),
          ),
        ]),
      );
}


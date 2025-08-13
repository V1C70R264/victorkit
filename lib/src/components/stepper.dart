import 'package:flutter/material.dart';
import '../foundation/responsive.dart';

class VictorStep {
  const VictorStep({required this.title, this.subtitle, this.content});
  final String title;
  final String? subtitle;
  final Widget? content;
}

class VictorStepper extends StatelessWidget {
  const VictorStepper({super.key, required this.steps, required this.currentStep});
  final List<VictorStep> steps;
  final int currentStep;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (int i = 0; i < steps.length; i++) ...[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  _Bullet(active: i <= currentStep),
                  if (i != steps.length - 1)
                    Container(width: 2, height: 32, color: theme.colorScheme.primary.withOpacity(0.3)),
                ],
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(steps[i].title, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
                  if (steps[i].subtitle != null) Text(steps[i].subtitle!, style: theme.textTheme.bodySmall),
                  if (i == currentStep && steps[i].content != null) Padding(padding: const EdgeInsets.only(top: 8), child: steps[i].content!),
                ]),
              ),
            ],
          ),
          SizedBox(height: VictorResponsive.scaled(context, base: 12)),
        ],
      ],
    );
  }
}

class _Bullet extends StatelessWidget {
  const _Bullet({required this.active});
  final bool active;
  @override
  Widget build(BuildContext context) {
    final size = VictorResponsive.scaled(context, base: 16, min: 12, max: 20);
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(shape: BoxShape.circle, color: active ? Theme.of(context).colorScheme.primary : Colors.transparent, border: Border.all(color: Theme.of(context).colorScheme.primary, width: 2)),
    );
  }
}

class VictorStepperPreview extends StatelessWidget {
  const VictorStepperPreview({super.key});
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.all(16),
        child: VictorStepper(
          currentStep: 1,
          steps: const [
            VictorStep(title: 'Account'),
            VictorStep(title: 'Profile', content: Text('Form fields here...')),
            VictorStep(title: 'Confirm'),
          ],
        ),
      );
}


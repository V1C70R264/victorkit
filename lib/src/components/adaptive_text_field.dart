import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../foundation/adaptive.dart';
import '../foundation/responsive.dart';

typedef VictorValidator = String? Function(String value);

/// Adaptive text field with built-in validation and platform styling.
///
/// Example:
/// ```dart
/// VictorAdaptiveTextField(
///   hintText: 'Email',
///   keyboardType: TextInputType.emailAddress,
///   validator: (v) => v.contains('@') ? null : 'Enter a valid email',
/// )
/// ```
class VictorAdaptiveTextField extends StatefulWidget {
  const VictorAdaptiveTextField({
    super.key,
    this.controller,
    this.hintText,
    this.prefixIcon,
    this.suffixIcon,
    this.obscureText = false,
    this.keyboardType,
    this.validator,
    this.onChanged,
    this.onSubmitted,
    this.radius,
  });

  final TextEditingController? controller;
  final String? hintText;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final bool obscureText;
  final TextInputType? keyboardType;
  final VictorValidator? validator;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final double? radius;

  @override
  State<VictorAdaptiveTextField> createState() => _VictorAdaptiveTextFieldState();
}

class _VictorAdaptiveTextFieldState extends State<VictorAdaptiveTextField> {
  late final TextEditingController _controller = widget.controller ?? TextEditingController();
  String? error;

  void _validate(String value) {
    if (widget.validator != null) {
      setState(() => error = widget.validator!(value));
    }
  }

  @override
  void dispose() {
    if (widget.controller == null) _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final radius = widget.radius ?? VictorResponsive.radius(context, base: 12);
    final iconSize = VictorResponsive.iconSize(context);

    final field = adaptive(
      context: context,
      material: TextField(
        controller: _controller,
        obscureText: widget.obscureText,
        keyboardType: widget.keyboardType,
        onChanged: (v) {
          _validate(v);
          widget.onChanged?.call(v);
        },
        onSubmitted: widget.onSubmitted,
        decoration: InputDecoration(
          hintText: widget.hintText,
          prefixIcon: widget.prefixIcon != null ? Icon(widget.prefixIcon, size: iconSize) : null,
          suffixIcon: widget.suffixIcon != null ? Icon(widget.suffixIcon, size: iconSize) : null,
          errorText: error,
          filled: true,
          fillColor: theme.colorScheme.surfaceContainerHighest.withOpacity(0.5),
          contentPadding: VictorResponsive.padding(context, base: 14, verticalFactor: 0.8, horizontalFactor: 1.0),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(radius), borderSide: BorderSide.none),
        ),
      ),
      cupertino: CupertinoTextField(
        controller: _controller,
        obscureText: widget.obscureText,
        keyboardType: widget.keyboardType,
        onChanged: (v) {
          _validate(v);
          widget.onChanged?.call(v);
        },
        onSubmitted: widget.onSubmitted,
        placeholder: widget.hintText,
        prefix: widget.prefixIcon != null
            ? Padding(
                padding: const EdgeInsets.only(left: 8),
                child: Icon(widget.prefixIcon, size: iconSize),
              )
            : null,
        suffix: widget.suffixIcon != null
            ? Padding(
                padding: const EdgeInsets.only(right: 8),
                child: Icon(widget.suffixIcon, size: iconSize),
              )
            : null,
        padding: VictorResponsive.padding(context, base: 14, verticalFactor: 0.8, horizontalFactor: 1.0),
        decoration: BoxDecoration(
          color: theme.colorScheme.surfaceContainerHighest.withOpacity(0.6),
          borderRadius: BorderRadius.circular(radius),
        ),
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        field,
        if (error != null)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text(error!, style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.error)),
          ),
      ],
    );
  }
}

class VictorAdaptiveTextFieldPreview extends StatelessWidget {
  const VictorAdaptiveTextFieldPreview({super.key});
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            VictorAdaptiveTextField(hintText: 'Email', prefixIcon: Icons.email_outlined),
            SizedBox(height: 12),
            VictorAdaptiveTextField(hintText: 'Password', prefixIcon: Icons.lock_outline, obscureText: true),
          ],
        ),
      );
}


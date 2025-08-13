import 'package:flutter/material.dart';
import '../foundation/responsive.dart';

class VictorAvatar extends StatelessWidget {
  const VictorAvatar({super.key, this.image, this.initials, this.size});
  final ImageProvider? image;
  final String? initials;
  final double? size;

  @override
  Widget build(BuildContext context) {
    final s = size ?? VictorResponsive.scaled(context, base: 44, min: 32, max: 72);
    return CircleAvatar(
      radius: s / 2,
      backgroundImage: image,
      child: image == null && initials != null ? Text(initials!) : null,
    );
  }
}

class VictorAvatarPreview extends StatelessWidget {
  const VictorAvatarPreview({super.key});
  @override
  Widget build(BuildContext context) => const Center(child: VictorAvatar(initials: 'VK'));
}


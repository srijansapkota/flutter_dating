import 'package:datingappflutter/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

class HeartIllustration extends StatelessWidget {
  const HeartIllustration({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      height: 200,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: brandPink.withValues(alpha: 0.1),
      ),
      child: Container(
        width: 130,
        height: 130,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: brandPink.withValues(alpha: 0.2),
        ),
        child: const Icon(Icons.favorite, size: 64, color: brandPink),
      ),
    );
  }
}

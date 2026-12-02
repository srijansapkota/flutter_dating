import 'package:datingappflutter/core/theme/app_theme.dart';
import 'package:datingappflutter/features/matches/widgets/heart_illustration.dart';
import 'package:flutter/material.dart';

class EmptyMatchesView extends StatelessWidget {
  const EmptyMatchesView({super.key, required this.onStartDiscovering});

  final VoidCallback onStartDiscovering;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const HeartIllustration(),
            const SizedBox(height: 32),
            const Text(
              'No matches yet',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text(
              "When someone likes you back, they'll show up here.",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey, fontSize: 16),
            ),
            const SizedBox(height: 28),
            FilledButton(
              onPressed: onStartDiscovering,
              style: FilledButton.styleFrom(backgroundColor: brandPink),
              child: const Text('Start discovering'),
            ),
          ],
        ),
      ),
    );
  }
}

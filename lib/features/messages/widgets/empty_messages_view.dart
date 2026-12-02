import 'package:datingappflutter/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

class EmptyMessagesView extends StatelessWidget {
  const EmptyMessagesView({super.key, required this.onStartDiscovering});

  final VoidCallback onStartDiscovering;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.chat_bubble_outline, size: 64, color: brandPink),
            const SizedBox(height: 32),
            const Text(
              'No messages yet',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text(
              "When you match with someone, your conversation will show up here.",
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

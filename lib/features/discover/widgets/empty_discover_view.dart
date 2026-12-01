import 'package:datingappflutter/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

class EmptyDiscoverView extends StatelessWidget {
  const EmptyDiscoverView({
    super.key,
    required this.hasSeenProfiles,
    required this.onRefresh,
  });

  final bool hasSeenProfiles;
  final VoidCallback onRefresh;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.favorite, size: 72, color: brandPink),
            const SizedBox(height: 24),
            Text(
              hasSeenProfiles
                  ? "You've Seen Everyone!"
                  : 'No Profiles Available',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Text(
              hasSeenProfiles
                  ? 'Check back later for new profiles.'
                  : 'Check back later for new people to meet.',
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.grey, fontSize: 16),
            ),
            const SizedBox(height: 24),
            ElevatedButton(onPressed: onRefresh, child: const Text('Refresh')),
          ],
        ),
      ),
    );
  }
}

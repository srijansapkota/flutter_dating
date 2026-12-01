import 'package:datingappflutter/features/discover/providers/swipe_provider.dart';
import 'package:datingappflutter/features/discover/widgets/empty_discover_view.dart';
import 'package:datingappflutter/features/discover/widgets/swipe_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DiscoverScreen extends ConsumerWidget {
  const DiscoverScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final swipeResult = ref.watch(swipeProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Discover'), centerTitle: true),
      body: swipeResult.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline, size: 48),
              const SizedBox(height: 16),
              const Text('Something went wrong'),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: ref.read(swipeProvider.notifier).refresh,
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
        data: (swipeState) => swipeState.hasMoreProfiles
            ? SwipeView(profile: swipeState.currentPotentialMatch!)
            : EmptyDiscoverView(
                hasSeenProfiles: swipeState.potentialMatches.isNotEmpty,
                onRefresh: ref.read(swipeProvider.notifier).refresh,
              ),
      ),
    );
  }
}

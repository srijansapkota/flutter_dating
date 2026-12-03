import 'package:datingappflutter/features/auth/providers/auth_provider.dart';
import 'package:datingappflutter/features/discover/providers/discover_provider.dart';
import 'package:datingappflutter/features/discover/widgets/empty_discover_view.dart';
import 'package:datingappflutter/features/discover/widgets/like_or_pass_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DiscoverScreen extends ConsumerWidget {
  const DiscoverScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final discoverResult = ref.watch(discoverProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Discover'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () async {
              await ref.read(authServiceProvider).signOut();
            },
            icon:const Icon(Icons.logout),
          ),
        ],
      ),
      body: discoverResult.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline, size: 48),
              const SizedBox(height: 16),
              Text('$error'),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: ref.read(discoverProvider.notifier).reloadProfiles,
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
        data: (discoverState) => discoverState.hasMoreProfiles
            ? LikeOrPassView(profile: discoverState.currentPotentialMatch!)
            : EmptyDiscoverView(
                hasSeenProfiles: discoverState.potentialMatches.isNotEmpty,
                onRefresh: ref.read(discoverProvider.notifier).reloadProfiles,
              ),
      ),
    );
  }
}

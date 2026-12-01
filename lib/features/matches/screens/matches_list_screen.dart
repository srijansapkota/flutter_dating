import 'package:datingappflutter/features/matches/providers/matches_provider.dart';
import 'package:datingappflutter/features/matches/widgets/empty_matches_view.dart';
import 'package:datingappflutter/features/matches/widgets/match_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MatchesListScreen extends ConsumerWidget {
  const MatchesListScreen({super.key, required this.onStartDiscovering});

  final VoidCallback onStartDiscovering;

  Future<void> _refreshMatches(WidgetRef ref) async {
    ref.invalidate(userMatchesProvider);
    await ref.read(userMatchesProvider.future);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userMatches = ref.watch(userMatchesProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Matches')),
      body: userMatches.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => Center(
          child: FilledButton(
            onPressed: () => ref.invalidate(userMatchesProvider),
            child: const Text('Failed to load matches. Retry'),
          ),
        ),
        data: (matchedProfiles) => matchedProfiles.isEmpty
            ? EmptyMatchesView(onStartDiscovering: onStartDiscovering)
            : RefreshIndicator(
                onRefresh: () => _refreshMatches(ref),
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: matchedProfiles.length,
                  itemBuilder: (context, index) =>
                      MatchTile(profile: matchedProfiles[index]),
                ),
              ),
      ),
    );
  }
}

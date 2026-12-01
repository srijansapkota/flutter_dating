import 'package:datingappflutter/features/auth/providers/auth_provider.dart';
import 'package:datingappflutter/features/discover/providers/swipe_state.dart';
import 'package:datingappflutter/features/discover/services/discover_service.dart';
import 'package:datingappflutter/features/matches/providers/matches_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final discoverServiceProvider = Provider((ref) => const DiscoverService());

class SwipeNotifier extends AsyncNotifier<SwipeState> {
  DiscoverService get _service => ref.read(discoverServiceProvider);

  Future<SwipeState> _loadPotentialMatches() async {
    return SwipeState(potentialMatches: await _service.getPotentialMatches());
  }

  @override
  Future<SwipeState> build() {
    ref.watch(currentUserProvider.select((user) => user?.id));
    return _loadPotentialMatches();
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(_loadPotentialMatches);
  }

  void pass() {
    final currentState = state.value;
    if (currentState == null || !currentState.hasMoreProfiles) return;

    state = AsyncData(currentState.advance());
  }

  Future<void> like() async {
    final currentState = state.value;
    if (currentState == null || !currentState.hasMoreProfiles) return;

    final likedProfile = currentState.currentPotentialMatch!;

    try {
      final isMatch = await _service.likeUserAndCheckForMatch(likedProfile.id);
      if (isMatch) ref.invalidate(userMatchesProvider);

      state = AsyncData(
        currentState.advance(matchedUser: isMatch ? likedProfile : null),
      );
    } catch (_) {
      state = AsyncData(currentState.advance());
    }
  }

  void dismissMatchDialog() {
    final currentState = state.value;
    if (currentState == null) return;

    state = AsyncData(currentState.withoutMatchedUser());
  }
}

final swipeProvider = AsyncNotifierProvider<SwipeNotifier, SwipeState>(
  SwipeNotifier.new,
);

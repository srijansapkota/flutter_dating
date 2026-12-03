import 'package:datingappflutter/features/auth/providers/auth_provider.dart';
import 'package:datingappflutter/features/discover/providers/discover_state.dart';
import 'package:datingappflutter/features/discover/services/discover_service.dart';
import 'package:datingappflutter/features/matches/providers/matches_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final discoverServiceProvider = Provider((ref) => const DiscoverService());

class DiscoverNotifier extends AsyncNotifier<DiscoverState> {
  DiscoverService get _service => ref.read(discoverServiceProvider);

  Future<DiscoverState> _loadPotentialMatches() async {
    return DiscoverState(
      potentialMatches: await _service.getPotentialMatches(),
    );
  }

  @override
  Future<DiscoverState> build() {
    ref.watch(currentUserProvider.select((user) => user?.id));
    return _loadPotentialMatches();
  }

  Future<void> reloadProfiles() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(_loadPotentialMatches);
  }

  void passCurrentProfile() {
    final currentState = state.value;
    if (currentState == null || !currentState.hasMoreProfiles) return;

    state = AsyncData(currentState.moveToNext());
  }

  Future<bool> likeCurrentProfile() async {
    final currentState = state.value;
    if (currentState == null || !currentState.hasMoreProfiles) return false;

    final likedProfile = currentState.currentPotentialMatch!;

    try {
      final isMatch = await _service.likeUserAndCheckForMatch(likedProfile.id);
      if (isMatch) ref.invalidate(userMatchesProvider);

      state = AsyncData(
        currentState.moveToNext(matchedUser: isMatch ? likedProfile : null),
      );
      return true;
    } catch (_) {
      return false;
    }
  }

  void dismissMatchDialog() {
    final currentState = state.value;
    if (currentState == null) return;

    state = AsyncData(currentState.withoutMatchedUser());
  }
}

final discoverProvider = AsyncNotifierProvider<DiscoverNotifier, DiscoverState>(
  DiscoverNotifier.new,
);

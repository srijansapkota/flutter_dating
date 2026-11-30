import 'package:datingappflutter/common/models/user_profile.dart';
import 'package:datingappflutter/features/auth/provider/auth_provider.dart';
import 'package:datingappflutter/features/discover/services/discover_service.dart';
import 'package:datingappflutter/features/matches/provider/matches_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final discoverServiceProvider = Provider((ref) => const DiscoverService());

class SwipeState {
  const SwipeState({
    required this.potentialMatches,
    this.currentIndex = 0,
    this.matchedUser,
  });

  final List<UserProfile> potentialMatches;
  final int currentIndex;
  final UserProfile? matchedUser;

  bool get hasMore => currentIndex < potentialMatches.length;

  UserProfile? get currentUser =>
      hasMore ? potentialMatches[currentIndex] : null;

  SwipeState advance({UserProfile? matchedUser}) {
    return SwipeState(
      potentialMatches: potentialMatches,
      currentIndex: currentIndex + 1,
      matchedUser: matchedUser,
    );
  }

  SwipeState withoutMatch() {
    return SwipeState(
      potentialMatches: potentialMatches,
      currentIndex: currentIndex,
    );
  }
}

class SwipeNotifier extends AsyncNotifier<SwipeState> {
  DiscoverService get _service => ref.read(discoverServiceProvider);

  Future<SwipeState> _load() async {
    return SwipeState(potentialMatches: await _service.getPotentialMatches());
  }

  @override
  Future<SwipeState> build() {
    ref.watch(currentUserProvider.select((user) => user?.id));
    return _load();
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(_load);
  }

  void pass() {
    final current = state.value;
    if (current == null || !current.hasMore) return;

    state = AsyncData(current.advance());
  }

  Future<void> like() async {
    final current = state.value;
    if (current == null || !current.hasMore) return;

    final person = current.currentUser!;

    try {
      final isMatch = await _service.likeUser(person.id);
      if (isMatch) ref.invalidate(userMatchesProvider);

      state = AsyncData(current.advance(matchedUser: isMatch ? person : null));
    } catch (_) {
      state = AsyncData(current.advance());
    }
  }

  void closeMatch() {
    final current = state.value;
    if (current == null) return;

    state = AsyncData(current.withoutMatch());
  }
}

final swipeProvider = AsyncNotifierProvider<SwipeNotifier, SwipeState>(
  SwipeNotifier.new,
);

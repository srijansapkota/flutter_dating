import 'package:datingappflutter/common/models/user_profile.dart';

class DiscoverState {
  const DiscoverState({
    required this.potentialMatches,
    this.currentIndex = 0,
    this.matchedUser,
  });

  final List<UserProfile> potentialMatches;
  final int currentIndex;
  final UserProfile? matchedUser;

  bool get hasMoreProfiles => currentIndex < potentialMatches.length;

  UserProfile? get currentPotentialMatch =>
      hasMoreProfiles ? potentialMatches[currentIndex] : null;

  DiscoverState moveToNext({UserProfile? matchedUser}) {
    return DiscoverState(
      potentialMatches: potentialMatches,
      currentIndex: currentIndex + 1,
      matchedUser: matchedUser,
    );
  }

  DiscoverState withoutMatchedUser() {
    return DiscoverState(
      potentialMatches: potentialMatches,
      currentIndex: currentIndex,
    );
  }
}

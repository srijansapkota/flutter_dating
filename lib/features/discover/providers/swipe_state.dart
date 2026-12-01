import 'package:datingappflutter/common/models/user_profile.dart';

class SwipeState {
  const SwipeState({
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

  SwipeState advance({UserProfile? matchedUser}) {
    return SwipeState(
      potentialMatches: potentialMatches,
      currentIndex: currentIndex + 1,
      matchedUser: matchedUser,
    );
  }

  SwipeState withoutMatchedUser() {
    return SwipeState(
      potentialMatches: potentialMatches,
      currentIndex: currentIndex,
    );
  }
}

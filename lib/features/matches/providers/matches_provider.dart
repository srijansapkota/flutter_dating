import 'package:datingappflutter/common/models/user_profile.dart';
import 'package:datingappflutter/features/auth/providers/auth_provider.dart';
import 'package:datingappflutter/features/matches/services/matches_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final matchesServiceProvider = Provider((ref) => const MatchesService());

final userMatchesProvider = FutureProvider<List<UserProfile>>((ref) {
  ref.watch(currentUserProvider.select((user) => user?.id));
  return ref.read(matchesServiceProvider).getUserMatches();
});

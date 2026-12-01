import 'package:datingappflutter/common/models/user_profile.dart';
import 'package:datingappflutter/features/auth/providers/auth_provider.dart';
import 'package:datingappflutter/features/profile/services/profile_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final profileServiceProvider = Provider((ref) => const ProfileService());

final currentProfileProvider = FutureProvider<UserProfile?>((ref) {
  ref.watch(currentUserProvider.select((user) => user?.id));
  return ref.read(profileServiceProvider).getCurrentUserProfile();
});

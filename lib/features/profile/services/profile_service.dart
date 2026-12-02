import 'dart:typed_data';

import 'package:datingappflutter/common/models/user_profile.dart';
import 'package:datingappflutter/core/supabase_client.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

const _profilePhotosBucketName = 'profile-photos';

class ProfileService {
  const ProfileService();

  Future<UserProfile?> getCurrentUserProfile() async {
    final userId = supabase.auth.currentUser?.id;
    if (userId == null) return null;

    final row = await supabase
        .from('users')
        .select(UserProfile.ownColumns)
        .eq('id', userId)
        .single();
    return UserProfile.fromJson(row);
  }

  Future<void> updateUserProfile({
    required String fullName,
    required String username,
    required String gender,
    required String birthdate,
    required String bio,
    String? avatarUrl,
  }) async {
    await supabase
        .from('users')
        .update({
          'full_name': fullName,
          'username': username,
          'gender': gender,
          'birthdate': birthdate,
          'bio': bio,
          'avatar_url': avatarUrl,
          'updated_at': DateTime.now().toIso8601String(),
        })
        .eq('id', currentUserId);
  }

  Future<String> uploadProfilePhoto({
    required Uint8List bytes,
    required String fileExtension,
  }) async {
    final fileName =
        '$currentUserId-${DateTime.now().millisecondsSinceEpoch}.$fileExtension';
    final photoStorage = supabase.storage.from(_profilePhotosBucketName);

    await photoStorage.uploadBinary(
      fileName,
      bytes,
      fileOptions: const FileOptions(upsert: false),
    );
    return photoStorage.getPublicUrl(fileName);
  }
}

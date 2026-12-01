import 'package:datingappflutter/common/models/user_profile.dart';
import 'package:datingappflutter/core/supabase_client.dart';

class DiscoverService {
  const DiscoverService();

  Future<List<UserProfile>> getPotentialMatches() async {
    final rows = await supabase.rpc('get_potential_matches') as List<dynamic>;
    return UserProfile.fromJsonList(rows);
  }

  Future<bool> likeUserAndCheckForMatch(String likedUserId) async {
    final likerId = currentUserId;

    final existingLike = await supabase
        .from('likes')
        .select('from_user_id')
        .eq('from_user_id', likerId)
        .eq('to_user_id', likedUserId)
        .maybeSingle();

    if (existingLike == null) {
      await supabase.from('likes').insert({
        'from_user_id': likerId,
        'to_user_id': likedUserId,
      });
    }

    final [firstUserId, secondUserId] = [likerId, likedUserId]..sort();

    final match = await supabase
        .from('matches')
        .select('user1_id')
        .eq('user1_id', firstUserId)
        .eq('user2_id', secondUserId)
        .maybeSingle();

    return match != null;
  }
}

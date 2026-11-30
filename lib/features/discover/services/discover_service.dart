import 'package:datingappflutter/common/models/user_profile.dart';
import 'package:datingappflutter/core/supabase_client.dart';

class DiscoverService {
  const DiscoverService();

  Future<List<UserProfile>> getPotentialMatches() async {
    final rows = await supabase.rpc('get_potential_matches') as List<dynamic>;
    return UserProfile.fromJsonList(rows);
  }

  Future<bool> likeUser(String toUserId) async {
    final myId = currentUserId;

    final alreadyLiked = await supabase
        .from('likes')
        .select('from_user_id')
        .eq('from_user_id', myId)
        .eq('to_user_id', toUserId)
        .maybeSingle();

    if (alreadyLiked == null) {
      await supabase.from('likes').insert({
        'from_user_id': myId,
        'to_user_id': toUserId,
      });
    }

    final [user1, user2] = [myId, toUserId]..sort();

    final match = await supabase
        .from('matches')
        .select('user1_id')
        .eq('user1_id', user1)
        .eq('user2_id', user2)
        .maybeSingle();

    return match != null;
  }
}

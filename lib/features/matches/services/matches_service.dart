import 'package:datingappflutter/common/models/user_profile.dart';
import 'package:datingappflutter/core/supabase_client.dart';

class MatchesService {
  const MatchesService();

  Future<List<UserProfile>> getUserMatches() async {
    final myId = currentUserId;

    final matches = await supabase
        .from('matches')
        .select('user1_id, user2_id')
        .or('user1_id.eq.$myId,user2_id.eq.$myId')
        .eq('is_active', true);

    if (matches.isEmpty) return [];

    final otherIds = matches
        .map<String>(
          (m) =>
              (m['user1_id'] == myId ? m['user2_id'] : m['user1_id']) as String,
        )
        .toList();

    final users = await supabase
        .from('users')
        .select(UserProfile.columns)
        .inFilter('id', otherIds);

    return UserProfile.fromJsonList(users);
  }
}

import 'package:datingappflutter/common/models/user_profile.dart';
import 'package:datingappflutter/core/supabase_client.dart';

class MatchesService {
  const MatchesService();

  Future<List<UserProfile>> getUserMatches() async {
    final userId = currentUserId;

    final matchRows = await supabase
        .from('matches')
        .select('user1_id, user2_id')
        .or('user1_id.eq.$userId,user2_id.eq.$userId')
        .eq('is_active', true);

    if (matchRows.isEmpty) return [];

    final otherUserIds = matchRows
        .map<String>(
          (matchRow) =>
              (matchRow['user1_id'] == userId
                      ? matchRow['user2_id']
                      : matchRow['user1_id'])
                  as String,
        )
        .toList();

    final userRows = await supabase
        .from('users')
        .select(UserProfile.columns)
        .inFilter('id', otherUserIds);

    return UserProfile.fromJsonList(userRows);
  }
}

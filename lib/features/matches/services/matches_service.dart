import 'package:datingappflutter/common/models/user_profile.dart';
import 'package:datingappflutter/core/supabase_client.dart';

class MatchesService {
  const MatchesService();

  Future<List<UserProfile>> getUserMatches() async {
    final rows = await supabase.rpc('get_user_matches') as List<dynamic>;
    return UserProfile.fromJsonList(rows);
  }
}

import 'package:datingappflutter/common/models/user_profile.dart';
import 'package:datingappflutter/features/messages/screens/message_screen.dart';
import 'package:flutter/material.dart';

class MatchTile extends StatelessWidget {
  const MatchTile({super.key, required this.profile});

  final UserProfile profile;

  void _openMessageScreen(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => MessageScreen(
          otherUserId: profile.id,
          otherUserName: profile.fullName,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final avatar = profile.avatarUrl;
    final hasAvatar = avatar != null && avatar.isNotEmpty;

    return Card(
      child: ListTile(
        leading: CircleAvatar(
          radius: 28,
          backgroundImage: hasAvatar ? NetworkImage(avatar) : null,
          child: hasAvatar ? null : const Icon(Icons.person),
        ),
        title: Text('${profile.fullName}, ${profile.age}'),
        subtitle: Text(
          '@${profile.username}\n${profile.bio}',
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
        ),
        isThreeLine: true,
        trailing: const Icon(Icons.chevron_right),
        onTap: () => _openMessageScreen(context),
      ),
    );
  }
}

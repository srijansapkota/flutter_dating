import 'package:datingappflutter/common/models/user_profile.dart';
import 'package:datingappflutter/common/utils/calculate_age.dart';
import 'package:datingappflutter/features/chat/screens/chat_screen.dart';
import 'package:flutter/material.dart';

class MatchTile extends StatelessWidget {
  const MatchTile({super.key, required this.profile});

  final UserProfile profile;

  void _openChat(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => ChatScreen(user: profile)),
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
        title: Text('${profile.fullName}, ${calculateAge(profile.birthdate)}'),
        subtitle: Text(
          '@${profile.username}\n${profile.bio}',
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
        ),
        isThreeLine: true,
        trailing: const Icon(Icons.chevron_right),
        onTap: () => _openChat(context),
      ),
    );
  }
}

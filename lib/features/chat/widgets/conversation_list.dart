import 'package:datingappflutter/common/models/user_profile.dart';
import 'package:datingappflutter/features/chat/providers/chat_provider.dart';
import 'package:datingappflutter/features/chat/screens/chat_screen.dart';
import 'package:datingappflutter/features/matches/providers/matches_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

class ConversationList extends ConsumerStatefulWidget {
  const ConversationList({super.key});

  @override
  ConsumerState<ConversationList> createState() => _ConversationListState();
}

class _ConversationListState extends ConsumerState<ConversationList> {
  late final StreamChannelListController _channelListController;

  @override
  void initState() {
    super.initState();
    final client = ref.read(streamClientProvider);
    _channelListController = StreamChannelListController(
      client: client,
      filter: Filter.in_('members', [client.state.currentUser!.id]),
    );
  }

  @override
  void dispose() {
    _channelListController.dispose();
    super.dispose();
  }

  UserProfile? _findMatchedProfile(Channel channel) {
    final signedInUserId = ref.read(streamClientProvider).state.currentUser?.id;
    final members = channel.state?.members ?? const <Member>[];
    final otherMembers = members.where(
      (member) => member.userId != signedInUserId,
    );
    if (otherMembers.isEmpty) return null;

    final matchedProfiles =
        ref.read(userMatchesProvider).value ?? const <UserProfile>[];
    final profiles = matchedProfiles.where(
      (profile) => profile.id == otherMembers.first.userId,
    );
    return profiles.isEmpty ? null : profiles.first;
  }

  void _openChat(Channel channel) {
    final profile = _findMatchedProfile(channel);
    if (profile == null) return;

    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => ChatScreen(user: profile)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return StreamChat(
      client: ref.read(streamClientProvider),
      child: StreamChannelListView(
        controller: _channelListController,
        onChannelTap: _openChat,
        emptyBuilder: (context) => const Center(
          child: Text('No chats yet. Open a match to start one.'),
        ),
      ),
    );
  }
}

import 'package:datingappflutter/features/messages/providers/message_provider.dart';
import 'package:datingappflutter/features/messages/screens/message_screen.dart';
import 'package:datingappflutter/features/messages/widgets/empty_messages_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

class ConversationList extends ConsumerStatefulWidget {
  const ConversationList({super.key, required this.onStartDiscovering});

  final VoidCallback onStartDiscovering;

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

  void _openMessageScreen(Channel channel) {
    final signedInUserId = ref.read(streamClientProvider).state.currentUser?.id;
    final otherMember = (channel.state?.members ?? const <Member>[])
        .where((member) => member.userId != signedInUserId)
        .firstOrNull;
    final otherUserId = otherMember?.userId;
    if (otherMember == null || otherUserId == null) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => MessageScreen(
          otherUserId: otherUserId,
          otherUserName: otherMember.user?.name ?? 'Conversation',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return StreamChat(
      client: ref.read(streamClientProvider),
      child: StreamChannelListView(
        controller: _channelListController,
        onChannelTap: _openMessageScreen,
        emptyBuilder: (context) =>
            EmptyMessagesView(onStartDiscovering: widget.onStartDiscovering),
      ),
    );
  }
}

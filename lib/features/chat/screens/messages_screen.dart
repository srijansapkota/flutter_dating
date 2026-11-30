import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';
import 'package:datingappflutter/common/models/user_profile.dart';
import 'package:datingappflutter/features/chat/provider/chat_provider.dart';
import 'package:datingappflutter/features/chat/screens/chat_screen.dart';
import 'package:datingappflutter/features/matches/provider/matches_provider.dart';

class MessagesScreen extends ConsumerWidget {
  const MessagesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final connection = ref.watch(streamConnectionProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Messages')),
      body: connection.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, st) => Center(
          child: FilledButton(
            onPressed: () => ref.invalidate(streamConnectionProvider),
            child: const Text('Failed to load chats. Retry'),
          ),
        ),
        data: (_) => const _ChannelList(),
      ),
    );
  }
}

class _ChannelList extends ConsumerStatefulWidget {
  const _ChannelList();

  @override
  ConsumerState<_ChannelList> createState() => _ChannelListState();
}

class _ChannelListState extends ConsumerState<_ChannelList> {
  late final StreamChannelListController _controller;

  @override
  void initState() {
    super.initState();
    final client = ref.read(streamClientProvider);
    _controller = StreamChannelListController(
      client: client,
      filter: Filter.in_('members', [client.state.currentUser!.id]),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _openChat(Channel channel) {
    final myId = ref.read(streamClientProvider).state.currentUser?.id;
    final members = channel.state?.members ?? const <Member>[];
    final others = members.where((m) => m.userId != myId);
    if (others.isEmpty) return;

    final matches =
        ref.read(userMatchesProvider).value ?? const <UserProfile>[];
    final found = matches.where((u) => u.id == others.first.userId);
    if (found.isEmpty) return;

    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => ChatScreen(user: found.first)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return StreamChat(
      client: ref.read(streamClientProvider),
      child: StreamChannelListView(
        controller: _controller,
        onChannelTap: _openChat,
        emptyBuilder: (context) => const Center(
          child: Text('No chats yet. Open a match to start one.'),
        ),
      ),
    );
  }
}

import 'package:datingappflutter/features/messages/providers/message_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

class MessageScreen extends ConsumerWidget {
  const MessageScreen({
    super.key,
    required this.otherUserId,
    required this.otherUserName,
  });

  final String otherUserId;
  final String otherUserName;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final messageChannel = ref.watch(messageChannelProvider(otherUserId));

    return Scaffold(
      appBar: AppBar(title: Text(otherUserName)),
      body: messageChannel.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Failed to load messages'),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: () =>
                    ref.invalidate(messageChannelProvider(otherUserId)),
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
        data: (channel) => StreamChat(
          client: ref.watch(streamClientProvider),
          child: StreamChannel(
            channel: channel,
            child: Column(
              children: [
                const Expanded(child: StreamMessageListView()),
                StreamMessageComposer(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

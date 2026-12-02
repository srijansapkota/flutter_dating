import 'package:datingappflutter/features/messages/providers/message_provider.dart';
import 'package:datingappflutter/features/messages/widgets/conversation_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MessagesScreen extends ConsumerWidget {
  const MessagesScreen({super.key, required this.onStartDiscovering});

  final VoidCallback onStartDiscovering;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final streamConnection = ref.watch(streamConnectionProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Messages')),
      body: streamConnection.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => Center(
          child: FilledButton(
            onPressed: () => ref.invalidate(streamConnectionProvider),
            child: const Text('Failed to load messages. Retry'),
          ),
        ),
        data: (_) => ConversationList(onStartDiscovering: onStartDiscovering),
      ),
    );
  }
}

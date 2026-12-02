import 'package:datingappflutter/config/environment.dart';
import 'package:datingappflutter/features/auth/providers/auth_provider.dart';
import 'package:datingappflutter/features/messages/services/stream_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

final streamClientProvider = Provider<StreamChatClient>((ref) {
  final client = StreamChatClient(Environment.streamApiKey);

  ref.listen(authStateProvider, (previous, next) {
    final previousUserId = previous?.value?.session?.user.id;
    final nextUserId = next.value?.session?.user.id;

    if (previousUserId != nextUserId && client.state.currentUser != null) {
      client.disconnectUser();
    }
  });

  return client;
});

final streamServiceProvider = Provider<StreamService>((ref) {
  return StreamService(ref.watch(streamClientProvider));
});

final streamConnectionProvider = FutureProvider.autoDispose<void>((ref) {
  ref.watch(currentUserProvider.select((user) => user?.id));
  return ref.watch(streamServiceProvider).connect();
});

final messageChannelProvider = FutureProvider.autoDispose
    .family<Channel, String>((ref, otherUserId) {
      return ref.watch(streamServiceProvider).openChannel(otherUserId);
    });

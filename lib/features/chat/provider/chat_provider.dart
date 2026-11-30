import 'package:datingappflutter/config/env.dart';
import 'package:datingappflutter/features/auth/provider/auth_provider.dart';
import 'package:datingappflutter/features/chat/services/stream_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

final streamClientProvider = Provider<StreamChatClient>((ref) {
  final client = StreamChatClient(Env.streamApiKey);

  ref.listen(authStateProvider, (previous, next) {
    final before = previous?.value?.session?.user.id;
    final after = next.value?.session?.user.id;

    if (before != after && client.state.currentUser != null) {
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

final chatChannelProvider = FutureProvider.autoDispose.family<Channel, String>((
  ref,
  otherUserId,
) {
  return ref.watch(streamServiceProvider).openChannel(otherUserId);
});

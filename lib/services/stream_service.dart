import 'package:stream_chat_flutter/stream_chat_flutter.dart';
import 'supabase_config.dart';

class StreamService {
  StreamService(this.client);

  final StreamChatClient client;
  Future<void>? _pending;

  Future<void> connect() {
    final pending = _pending;
    if (pending != null) return pending;
    if (client.state.currentUser != null) return Future.value();

    return _pending = _connect().whenComplete(() => _pending = null);
  }

  Future<void> _connect() async {
    final res = await supabase.functions.invoke('stream-token');
    final data = res.data as Map<String, dynamic>;

    await client.connectUser(
      User(
        id: data['userId'] as String,
        name: data['userName'] as String?,
        image: data['userImage'] as String?,
      ),
      data['token'] as String,
    );
  }

  Future<void> disconnect() async {
    if (client.state.currentUser == null) return;
    await client.disconnectUser();
  }

  Future<Channel> openChannel(String otherUserId) async {
    await connect();

    final res = await supabase.functions.invoke(
      'create-or-get-channel',
      body: {'otherUserId': otherUserId},
    );
    final data = res.data as Map<String, dynamic>;

    final channel = client.channel(
      data['channelType'] as String,
      id: data['channelId'] as String,
    );
    await channel.watch();
    return channel;
  }
}

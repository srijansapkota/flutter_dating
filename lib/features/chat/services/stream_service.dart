import 'package:datingappflutter/core/supabase_client.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

class StreamService {
  StreamService(this.client);

  final StreamChatClient client;
  Future<void>? _pending;

  Future<void> connect() {
    if (client.state.currentUser != null) return Future.value();
    return _pending ??= _connect().whenComplete(() => _pending = null);
  }

  Future<void> _connect() async {
    final data = await _callFunction('stream-token');

    await client.connectUser(
      User(
        id: data['userId'] as String,
        name: data['userName'] as String?,
        image: data['userImage'] as String?,
      ),
      data['token'] as String,
    );
  }

  Future<Channel> openChannel(String otherUserId) async {
    await connect();

    final data = await _callFunction(
      'create-or-get-channel',
      body: {'otherUserId': otherUserId},
    );

    final channel = client.channel(
      data['channelType'] as String,
      id: data['channelId'] as String,
    );
    await channel.watch();
    return channel;
  }

  Future<Map<String, dynamic>> _callFunction(
    String name, {
    Map<String, dynamic>? body,
  }) async {
    final res = await supabase.functions.invoke(name, body: body);
    return res.data as Map<String, dynamic>;
  }
}

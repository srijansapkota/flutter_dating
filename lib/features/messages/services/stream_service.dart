import 'package:datingappflutter/core/supabase_client.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

class StreamService {
  StreamService(this.client);

  final StreamChatClient client;
  Future<void>? _pendingConnection;

  Future<void> connect() {
    if (client.state.currentUser != null) return Future.value();
    return _pendingConnection ??= _connectUser().whenComplete(
      () => _pendingConnection = null,
    );
  }

  Future<void> _connectUser() async {
    final tokenResponse = await _invokeEdgeFunction('stream-token');

    await client.connectUser(
      User(
        id: tokenResponse['userId'] as String,
        name: tokenResponse['userName'] as String?,
        image: tokenResponse['userImage'] as String?,
      ),
      tokenResponse['token'] as String,
    );
  }

  Future<Channel> openChannel(String otherUserId) async {
    await connect();

    final channelResponse = await _invokeEdgeFunction(
      'create-or-get-channel',
      body: {'otherUserId': otherUserId},
    );

    final channel = client.channel(
      channelResponse['channelType'] as String,
      id: channelResponse['channelId'] as String,
    );
    await channel.watch();
    return channel;
  }

  Future<Map<String, dynamic>> _invokeEdgeFunction(
    String functionName, {
    Map<String, dynamic>? body,
  }) async {
    final response = await supabase.functions.invoke(functionName, body: body);
    return response.data as Map<String, dynamic>;
  }
}

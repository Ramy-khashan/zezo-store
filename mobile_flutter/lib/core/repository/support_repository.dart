import 'dart:async';

import 'package:socket_io_client/socket_io_client.dart' as io;

import 'api_client.dart';
import 'api_exception.dart';
import 'env.dart';
import 'models/order_models.dart';
import 'token_storage.dart';

/// History over REST, live messages over Socket.IO (/support namespace).
class SupportRepository {
  SupportRepository(this._api, this._tokens);
  final ApiClient _api;
  final TokenStorage _tokens;

  io.Socket? _socket;
  final _messages = StreamController<ChatMessage>.broadcast();
  final _connected = StreamController<bool>.broadcast();

  Stream<ChatMessage> get messages => _messages.stream;
  Stream<bool> get connected => _connected.stream;

  Future<List<ChatMessage>> history(String customerId) => guard(() async {
        final res = await _api.dio.get('/support-chat/$customerId/messages');
        return (res.data as List).map((e) => ChatMessage.fromJson(Map<String, dynamic>.from(e))).toList();
      });

  void connect() {
    _socket?.dispose();
    _socket = io.io(
      '${Env.socketUrl}/support',
      io.OptionBuilder().setTransports(['websocket']).setAuth({'token': _tokens.token}).disableAutoConnect().build(),
    )
      ..onConnect((_) => _connected.add(true))
      ..onDisconnect((_) => _connected.add(false))
      ..on('message', (data) => _messages.add(ChatMessage.fromJson(Map<String, dynamic>.from(data as Map))))
      ..connect();
  }

  void send(String text) => _socket?.emit('message', {'text': text});

  void disconnect() {
    _socket?.dispose();
    _socket = null;
  }
}

import 'package:flutter/material.dart';
import 'package:socket_io_client/socket_io_client.dart' as io;

import '../../../core/di.dart';
import '../../../core/env.dart';
import '../../../core/l10n/tr.dart';

/// Live chat with the store (NestJS /support namespace).
class SupportChatPage extends StatefulWidget {
  const SupportChatPage({super.key});

  @override
  State<SupportChatPage> createState() => _SupportChatPageState();
}

class _SupportChatPageState extends State<SupportChatPage> {
  io.Socket? _socket;
  String? _myId;
  final _messages = <Map<String, dynamic>>[];
  final _text = TextEditingController();

  @override
  void initState() {
    super.initState();
    _connect();
  }

  Future<void> _connect() async {
    final token = await tokenStorage.read();
    final me = await authRepository.me();
    _myId = me['id'] as String;
    final history = await apiClient.dio.get('/support-chat/$_myId/messages');
    setState(() => _messages.addAll((history.data as List).cast<Map<String, dynamic>>()));

    _socket = io.io(
      '${Env.socketUrl}/support',
      io.OptionBuilder().setTransports(['websocket']).setAuth({'token': token}).disableAutoConnect().build(),
    );
    _socket!.on('message', (data) {
      if (mounted) setState(() => _messages.add(Map<String, dynamic>.from(data as Map)));
    });
    _socket!.connect();
  }

  void _send() {
    final text = _text.text.trim();
    if (text.isEmpty) return;
    _socket?.emit('message', {'text': text});
    _text.clear();
  }

  @override
  void dispose() {
    _socket?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(tr(context, 'Support', 'الدعم'))),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length,
              itemBuilder: (_, i) {
                final m = _messages[i];
                final mine = m['senderId'] == _myId;
                return Align(
                  alignment: mine ? AlignmentDirectional.centerEnd : AlignmentDirectional.centerStart,
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    decoration: BoxDecoration(
                      color: mine ? Theme.of(context).colorScheme.primary : Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(m['text'] ?? '', style: TextStyle(color: mine ? Colors.white : null)),
                  ),
                );
              },
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Row(children: [
                Expanded(child: TextField(controller: _text, decoration: InputDecoration(hintText: tr(context, 'Write a message', 'اكتب رسالة')))),
                IconButton(icon: const Icon(Icons.send), onPressed: _send),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

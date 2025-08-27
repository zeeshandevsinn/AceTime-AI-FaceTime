import 'package:flutter/material.dart';

class ChatScreen extends StatefulWidget {
  static const route = '/chat';
  final String conversationId;
  const ChatScreen({super.key, required this.conversationId});
  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final ctrl = TextEditingController();
  final items = <_Msg>[
    const _Msg(me: false, text: 'Hey! Ready for the call?'),
    const _Msg(me: true, text: 'Yep, starting now.'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Chat — ${widget.conversationId}')),
      body: Column(children: [
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: items.length,
            itemBuilder: (_, i) => Align(
              alignment: items[i].me ? Alignment.centerRight : Alignment.centerLeft,
              child: Container(
                margin: const EdgeInsets.symmetric(vertical: 6),
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                constraints: const BoxConstraints(maxWidth: 320),
                decoration: BoxDecoration(
                  color: items[i].me ? const Color(0xFF2A2F4A) : const Color(0xFF1B1E2E),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Text(items[i].text),
              ),
            ),
          ),
        ),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
            child: Row(children: [
              Expanded(child: TextField(controller: ctrl, decoration: const InputDecoration(hintText: 'Type a message'))),
              const SizedBox(width: 8),
              ElevatedButton(onPressed: _send, child: const Icon(Icons.send)),
            ]),
          ),
        ),
      ]),
    );
  }

  void _send() {
    if (ctrl.text.trim().isEmpty) return;
    setState(() { items.add(_Msg(me: true, text: ctrl.text.trim())); ctrl.clear(); });
  }
}

class _Msg { final bool me; final String text; const _Msg({required this.me, required this.text}); }
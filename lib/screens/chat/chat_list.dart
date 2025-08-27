import 'package:flutter/material.dart';
import 'chat_screen.dart';

class ChatList extends StatelessWidget {
  const ChatList({super.key});
  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: 8,
      separatorBuilder: (_, __) => const Divider(height: 1, color: Colors.white12),
      itemBuilder: (_, i) => ListTile(
        leading: const CircleAvatar(radius: 24, child: Icon(Icons.person)),
        title: Text('Alex #$i'),
        subtitle: const Opacity(opacity: .7, child: Text('Last message preview…')),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => Navigator.pushNamed(context, ChatScreen.route, arguments: 'conv_$i'),
      ),
    );
  }
}

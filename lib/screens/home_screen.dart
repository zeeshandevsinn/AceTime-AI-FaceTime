import 'package:ace_time/Providers/gemeniprovider.dart';
import 'package:ace_time/screens/settings/settingsscreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_streaming_text_markdown/flutter_streaming_text_markdown.dart';
import 'package:provider/provider.dart';

import '../widgets/gradient_appbar.dart';
import 'call/call_start_sheet.dart';
import 'chat/chat_list.dart';


class HomeScreen extends StatefulWidget {
  static const route = '/home';
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int index = 0;
  @override
  Widget build(BuildContext context) {
    final pages = [
      const _CallsTab(),
      const ChatList(),
     _AIAssistantTab(),
    ];
    return Scaffold(
      appBar: GradientAppBar(
        title: index == 0 ? 'Calls' : index == 1 ? 'Chats' : 'Ace AI',
        actions: [IconButton(onPressed: () => Navigator.pushNamed(context, SettingsScreen.route), icon: const Icon(Icons.settings))],
      ),
      body: pages[index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (i) => setState(() => index = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.videocam_outlined), selectedIcon: Icon(Icons.videocam), label: 'Calls'),
          NavigationDestination(icon: Icon(Icons.chat_bubble_outline), selectedIcon: Icon(Icons.chat_bubble), label: 'Chats'),
          NavigationDestination(icon: Icon(Icons.bolt_outlined), selectedIcon: Icon(Icons.bolt), label: 'AI'),
        ],
      ),
      floatingActionButton: index == 0 ? FloatingActionButton.extended(
        onPressed: () => showModalBottomSheet(context: context, isScrollControlled: true, builder: (_) => const CallStartSheet()),
        icon: const Icon(Icons.add), label: const Text('New Call'),
      ) : null,
    );
  }
}

class _CallsTab extends StatelessWidget {
  const _CallsTab();
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: 4,
      itemBuilder: (_, i) => ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        leading: const CircleAvatar(radius: 24, child: Icon(Icons.person)),
        title: Text('Call with Alex #$i'),
        subtitle: const Opacity(opacity: .7, child: Text('Yesterday · 14:22')),
        trailing: IconButton(icon: const Icon(Icons.play_arrow), onPressed: () {}),
        onTap: () {},
      ),
    );
  }
}

class _AIAssistantTab extends StatefulWidget {
  _AIAssistantTab();

  @override
  State<_AIAssistantTab> createState() => _AIAssistantTabState();
}

class _AIAssistantTabState extends State<_AIAssistantTab> {
  final ctrl = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Ask Ace', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700)),
          const SizedBox(height: 12),
          const Opacity(opacity: .7, child: Text('Summarize calls, extract actions, or brainstorm ideas.')),
          const SizedBox(height: 24),
          TextField(controller: ctrl,
              decoration: const InputDecoration(
              hintText: 'E.g. Summarize my last call with Alex')),
          const SizedBox(height: 12),
          SizedBox(width: double.infinity, child: ElevatedButton(onPressed: () {
            if (ctrl.text.trim().isEmpty) return;
            final text = ctrl.text.trim();
            context.read<chatprovider>().sendRequest(text);
            ctrl.clear();
          }, child: const Text('Ask'))),
          Consumer<chatprovider>(
            builder: (ctx, provider, _) {
              return SizedBox(
                height: 450,
                width: double.infinity,
                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: ListView.builder(
                    itemCount: provider.response.length,
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          // User Question Bubble
                          Align(
                            alignment: Alignment.centerRight,
                            child: Container(
                              margin: const EdgeInsets.symmetric(vertical: 6),
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.blueAccent.shade100,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Text(
                                provider.input[index],
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 15,
                                ),
                              ),
                            ),
                          ),

                          // AI Response Bubble
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Container(
                              margin: const EdgeInsets.symmetric(vertical: 6),
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.blueAccent.shade100,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: provider.loading == true &&
                                  index == provider.response.length - 1
                                  ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(strokeWidth: 2),
                              )
                                  : StreamingTextMarkdown.chatGPT(
                                text: provider.response[index],
                               styleSheet: TextStyle(
                                 color: Colors.black,
                                 fontSize: 15,
                               ),
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              );
            },
          )

          ,

        ],
      ),
    );
  }
}
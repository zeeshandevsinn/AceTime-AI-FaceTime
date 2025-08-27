import 'package:flutter/material.dart';

class SummaryScreen extends StatelessWidget {
  static const route = '/summary';
  final String callId;
  const SummaryScreen({super.key, required this.callId});
  @override
  Widget build(BuildContext context) {
    final bullets = const [
      'Discussed onboarding timeline',
      'Agreed on API contract for transcripts',
      'Decided to use LiveKit for RTC',
    ];
    final actions = const ['Share API keys', 'Create room invite flow', 'Deploy Functions'];
    final decisions = const ['Use Firestore for chat store'];

    return Scaffold(
      appBar: AppBar(title: Text('AI Highlights — $callId')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Summary', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          ...bullets.map((b) => ListTile(leading: const Icon(Icons.bolt), title: Text(b))),
          const Divider(),
          const Text('Action Items', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          ...actions.map((a) => ListTile(leading: const Icon(Icons.check_circle_outline), title: Text(a))),
          const Divider(),
          const Text('Decisions', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          ...decisions.map((d) => ListTile(leading: const Icon(Icons.gavel), title: Text(d))),
        ],
      ),
    );
  }
}
import 'package:flutter/material.dart';
import '../widgets/glass_card.dart';
import 'login_screen.dart';
class OnboardingScreen extends StatelessWidget {
  static const route = '/onboarding';
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.fromLTRB(24, 60, 24, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Meet AceTime', style: TextStyle(fontSize: 32, fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            const Opacity(opacity: .75, child: Text('FaceTime + ChatGPT + WhatsApp')),
            const SizedBox(height: 24),
            Expanded(
              child: ListView(
                children: const [
                  _Feat(icon: Icons.videocam, title: 'Crystal Calls', sub: 'Low-latency, high-quality video'),
                  _Feat(icon: Icons.subtitles, title: 'Live Transcripts', sub: 'Real-time captions & logs'),
                  _Feat(icon: Icons.bolt, title: 'AI Highlights', sub: 'Notes, actions, decisions'),
                  _Feat(icon: Icons.draw, title: 'Creative Canvas', sub: 'Co-create ideas in the chat'),
                ],
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pushReplacementNamed(context, LoginScreen.route),
                child: const Text('Get Started'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
class _Feat extends StatelessWidget {
  final IconData icon; final String title; final String sub;
  const _Feat({required this.icon, required this.title, required this.sub});
  @override
  Widget build(BuildContext context) {
    return GlassCard(
      margin: const EdgeInsets.only(bottom: 14),
      child: Row(
        children: [
          Container(
            decoration: BoxDecoration(
              color: const Color(0xFF6AE3FF).withOpacity(.15),
              borderRadius: BorderRadius.circular(14),
            ),
            padding: const EdgeInsets.all(12),
            child: Icon(icon, color: const Color(0xFF6AE3FF)),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
              const SizedBox(height: 4),
              Opacity(opacity: .75, child: Text(sub)),
            ]),
          )
        ],
      ),
    );
  }
}
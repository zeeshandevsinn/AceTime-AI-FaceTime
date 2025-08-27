import 'package:flutter/material.dart';

class CallArgs { final String callId; final String token; final String wsUrl; CallArgs({required this.callId, required this.token, required this.wsUrl}); }

class CallScreen extends StatefulWidget {
  static const route = '/call';
  final CallArgs args;
  const CallScreen({super.key, required this.args});

  @override
  State<CallScreen> createState() => _CallScreenState();
}

class _CallScreenState extends State<CallScreen> {
  bool mic = true, cam = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(backgroundColor: Colors.transparent),
      body: Stack(children: [
        // Placeholder video grid surface — integrate RoomWidget here
        Positioned.fill(
          child: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF0E1225), Color(0xFF101426)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.videocam, size: 64, color: Color(0xFF6AE3FF)),
                  const SizedBox(height: 12),
                  Text('Room: ${widget.args.callId}', style: const TextStyle(fontSize: 16)),
                ],
              ),
            ),
          ),
        ),
        // Live transcript overlay
        Positioned(
          left: 16, right: 16, bottom: 120,
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(.45),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.white.withOpacity(.08)),
            ),
            child: const Text('...listening (transcript will appear here)...', style: TextStyle(color: Colors.white)),
          ),
        ),
        // Controls
        Positioned(
          left: 0, right: 0, bottom: 24,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _CircleIcon(
                icon: mic ? Icons.mic : Icons.mic_off,
                onTap: () => setState(() => mic = !mic),
              ),
              const SizedBox(width: 16),
              _CircleIcon(
                icon: cam ? Icons.videocam : Icons.videocam_off,
                onTap: () => setState(() => cam = !cam),
              ),
              const SizedBox(width: 16),
              _CircleIcon(
                icon: Icons.flip_camera_android,
                onTap: () {},
              ),
              const SizedBox(width: 16),
              _CircleIcon(
                bg: Colors.red,
                icon: Icons.call_end,
                onTap: () => Navigator.pop(context),
              ),
            ],
          ),
        )
      ]),
    );
  }
}

class _CircleIcon extends StatelessWidget {
  final IconData icon; final VoidCallback onTap; final Color bg;
  const _CircleIcon({required this.icon, required this.onTap, this.bg = const Color(0xFF1E2235)});
  @override
  Widget build(BuildContext context) {
    return InkResponse(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: bg, shape: BoxShape.circle, boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(.3), blurRadius: 14, offset: const Offset(0, 6)),
        ]),
        child: Icon(icon, color: Colors.white),
      ),
    );
  }
}
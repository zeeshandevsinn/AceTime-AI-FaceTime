import 'package:flutter/material.dart';
import 'call_screen.dart';

class CallStartSheet extends StatefulWidget {
  const CallStartSheet({super.key});
  @override
  State<CallStartSheet> createState() => _CallStartSheetState();
}

class _CallStartSheetState extends State<CallStartSheet> {
  final roomCtrl = TextEditingController();
  bool creating = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Start or Join a Call', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
            const SizedBox(height: 12),
            TextField(controller: roomCtrl, decoration: const InputDecoration(hintText: 'Room ID (leave empty to create)')),
            const SizedBox(height: 14),
            Row(children: [
              Expanded(child: OutlinedButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel'))),
              const SizedBox(width: 12),
              Expanded(child: ElevatedButton(onPressed: creating ? null : _proceed, child: creating ? const CircularProgressIndicator() : const Text('Continue'))),
            ])
          ],
        ),
      ),
    );
  }

  Future<void> _proceed() async {
    setState(() => creating = true);
    await Future.delayed(const Duration(milliseconds: 600));
    if (!mounted) return;
    setState(() => creating = false);
    final id = roomCtrl.text.isEmpty ? DateTime.now().millisecondsSinceEpoch.toString() : roomCtrl.text;
    Navigator.pop(context);
    Navigator.pushNamed(context, CallScreen.route, arguments: CallArgs(callId: id, token: 'TOKEN_FROM_FUNCTION', wsUrl: 'wss://your-livekit'));
  }
}
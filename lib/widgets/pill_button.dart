import 'package:flutter/material.dart';

class PillButton extends StatelessWidget {
  final String label; final VoidCallback onPressed; final IconData? icon; final bool loading;
  const PillButton({super.key, required this.label, required this.onPressed, this.icon, this.loading=false});
  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: loading ? null : onPressed,
      icon: loading ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2)) : Icon(icon ?? Icons.bolt),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        shape: const StadiumBorder(),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      ),
    );
  }
}
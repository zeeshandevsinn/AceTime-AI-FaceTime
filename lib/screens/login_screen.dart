import 'package:flutter/material.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/pill_button.dart';
import 'home_screen.dart';


class LoginScreen extends StatefulWidget {
  static const route = '/login';
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final email = TextEditingController();
  final pass = TextEditingController();
  bool loading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Welcome back', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w700)),
            const SizedBox(height: 6),
            const Opacity(opacity: .7, child: Text('Sign in to continue')),
            const SizedBox(height: 24),
            GlassCard(
              child: Column(children: [
                TextField(controller: email, decoration: const InputDecoration(labelText: 'Email', hintText: 'you@acetime.app')),
                const SizedBox(height: 12),
                TextField(controller: pass, decoration: const InputDecoration(labelText: 'Password'), obscureText: true),
                const SizedBox(height: 16),
                PillButton(label: 'Sign In', onPressed: _signIn, icon: Icons.login, loading: loading),
              ]),
            ),
            const SizedBox(height: 16),
            TextButton(onPressed: _continueAnon, child: const Text('Continue without account')),
          ],
        ),
      ),
    );
  }

  Future<void> _signIn() async {
    setState(() => loading = true);
    await Future.delayed(const Duration(milliseconds: 800));
    if (!mounted) return; setState(() => loading = false);
    Navigator.pushReplacementNamed(context, HomeScreen.route);
  }

  void _continueAnon() {
    Navigator.pushReplacementNamed(context, HomeScreen.route);
  }
}
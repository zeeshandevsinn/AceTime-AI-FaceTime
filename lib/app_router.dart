import 'package:ace_time/screens/chat/chat_list.dart';
import 'package:ace_time/screens/home_screen.dart';
import 'package:ace_time/screens/login_screen.dart';
import 'package:ace_time/screens/onbording.dart';
import 'package:ace_time/screens/settings/settingsscreen.dart';
import 'package:ace_time/screens/summary_screen.dart';
import 'package:flutter/material.dart';
import '../screens/splash_screen.dart';
import '../screens/call/call_screen.dart';
import '../screens/chat/chat_screen.dart';


class AppRouter {
  static Route onGenerateRoute(RouteSettings s) {
    switch (s.name) {
      case SplashScreen.route:
        return _r(const SplashScreen());
      case OnboardingScreen.route:
        return _r(const OnboardingScreen());
      case LoginScreen.route:
        return _r(const LoginScreen());
      case HomeScreen.route:
        return _r(const HomeScreen());
      case CallScreen.route:
        final args = s.arguments as CallArgs;
        return _r(CallScreen(args: args));
      case ChatScreen.route:
        final id = s.arguments as String; // conversationId
        return _r(ChatScreen(conversationId: id));
      case SummaryScreen.route:
        final callId = s.arguments as String;
        return _r(SummaryScreen(callId: callId));
      case SettingsScreen.route:
        return _r(const SettingsScreen());
      default:
        return _r(const Scaffold(body: Center(child: Text('Route not found'))));
    }
  }

  static MaterialPageRoute _r(Widget c) => MaterialPageRoute(builder: (_) => c);
}
import 'package:flutter/material.dart';
import 'package:tournament_system/presentation/mobile/auth/screens/welcome_screen.dart';
import '../core/theme/app_theme.dart';
import 'app_shell.dart';
import '../presentation/mobile/auth/screens/welcome_screen.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const WelcomeScreen(),
    );
  }
}

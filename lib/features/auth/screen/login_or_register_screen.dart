import 'package:flutter/material.dart';
import 'package:messenger/features/auth/screen/login_screen.dart';
import 'package:messenger/features/auth/screen/register_screen.dart';

class LoginOrRegisterScreen extends StatefulWidget {
  const LoginOrRegisterScreen({super.key});

  @override
  State<LoginOrRegisterScreen> createState() => _LoginOrRegisterScreenState();
}

class _LoginOrRegisterScreenState extends State<LoginOrRegisterScreen> {
  bool _showLoginScreen = true;

  void _toggleScreens() {
    setState(() {
      _showLoginScreen = !_showLoginScreen;
    });
  }

  @override
  Widget build(BuildContext context) {
    return _showLoginScreen
        ? LoginScreen(onPressed: _toggleScreens)
        : RegisterScreen(onPressed: _toggleScreens);
  }
}

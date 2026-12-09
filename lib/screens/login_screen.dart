import 'package:flutter/material.dart';

import '../routes.dart';
import '../session.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  void _start(BuildContext context, String provider) {
    final session = AppSession.instance;
    session.loginProvider = provider;

    if (session.loggedIn) {
      Navigator.pushNamedAndRemoveUntil(context, Routes.main, (route) => false);
      return;
    }
    Navigator.pushNamed(context, Routes.signupNickname);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1C1C1C),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const Spacer(),
              const Text(
                '모여볼',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'KBO 경기를 함께 볼 펍',
                style: TextStyle(color: Colors.white70),
              ),
              const Spacer(),
              _SocialButton(
                label: '네이버로 시작하기',
                color: const Color(0xFF03C75A),
                onPressed: () => _start(context, '네이버'),
              ),
              const SizedBox(height: 12),
              _SocialButton(
                label: '카카오로 시작하기',
                color: const Color(0xFFFEE500),
                foreground: Colors.black,
                onPressed: () => _start(context, '카카오'),
              ),
              const SizedBox(height: 16),
              const Text(
                '개인정보처리방침',
                style: TextStyle(
                  color: Colors.white54,
                  decoration: TextDecoration.underline,
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}

class _SocialButton extends StatelessWidget {
  const _SocialButton({
    required this.label,
    required this.color,
    required this.onPressed,
    this.foreground = Colors.white,
  });

  final String label;
  final Color color;
  final Color foreground;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: FilledButton(
        style: FilledButton.styleFrom(
          backgroundColor: color,
          foregroundColor: foreground,
        ),
        onPressed: onPressed,
        child: Text(label),
      ),
    );
  }
}

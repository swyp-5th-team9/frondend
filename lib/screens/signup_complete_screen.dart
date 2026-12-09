import 'package:flutter/material.dart';

import '../routes.dart';
import '../session.dart';

class SignupCompleteScreen extends StatelessWidget {
  const SignupCompleteScreen({super.key});

  void _start(BuildContext context) {
    AppSession.instance.completeSignup();
    // 가입 화면을 뒤로 가기로 다시 열지 않도록, 쌓인 화면을 지우고 메인으로 간다.
    Navigator.pushNamedAndRemoveUntil(context, Routes.main, (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    final session = AppSession.instance;
    return Scaffold(
      backgroundColor: const Color(0xFF1C1C1C),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Spacer(),
              Text(
                '${session.nickname}님,\n가입이 끝났어요',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                '응원 구단: ${session.teams.join(', ')}',
                style: const TextStyle(color: Colors.white70),
              ),
              const Spacer(),
              FilledButton(
                onPressed: () => _start(context),
                child: const Text('시작하기'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

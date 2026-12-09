import 'package:flutter/material.dart';

import '../routes.dart';
import '../session.dart';
import '../widgets/page_scaffold.dart';

class SignupNicknameScreen extends StatefulWidget {
  const SignupNicknameScreen({super.key});

  @override
  State<SignupNicknameScreen> createState() => _SignupNicknameScreenState();
}

class _SignupNicknameScreenState extends State<SignupNicknameScreen> {
  // 입력칸의 글자를 들고 있는 객체. 화면이 사라질 때 dispose 로 치운다.
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _next() {
    final nickname = _controller.text.trim();
    if (nickname.isEmpty) return;
    AppSession.instance.nickname = nickname;
    Navigator.pushNamed(context, Routes.signupTeam);
  }

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: '회원가입 1/3',
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '닉네임을 입력해 주세요',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _controller,
              autofocus: true,
              decoration: const InputDecoration(
                hintText: '예: 잠실직관러',
                border: OutlineInputBorder(),
              ),
              onChanged: (_) => setState(() {}),
              onSubmitted: (_) => _next(),
            ),
            const Spacer(),
            FilledButton(
              onPressed: _controller.text.trim().isEmpty ? null : _next,
              child: const Text('다음'),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}

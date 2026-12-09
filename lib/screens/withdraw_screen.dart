import 'package:flutter/material.dart';

import '../routes.dart';
import '../session.dart';
import '../widgets/page_scaffold.dart';

const _reasons = [
  '자주 사용하지 않아요',
  '원하는 펍 정보가 부족해요',
  '정보가 정확하지 않아요',
  '앱 오류·불편이 있어요',
  '기타',
];

class WithdrawScreen extends StatefulWidget {
  const WithdrawScreen({super.key});

  @override
  State<WithdrawScreen> createState() => _WithdrawScreenState();
}

class _WithdrawScreenState extends State<WithdrawScreen> {
  String? _reason;
  bool _agreed = false;

  Future<void> _withdraw() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('정말 탈퇴하시겠어요?'),
          content: const Text('이 초안에서는 메모리에 있던 로그인만 지워요.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('취소'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('탈퇴'),
            ),
          ],
        );
      },
    );
    if (ok != true || !mounted) return;
    AppSession.instance.logout();
    Navigator.pushNamedAndRemoveUntil(context, Routes.login, (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    final canSubmit = _reason != null && _agreed;
    return PageScaffold(
      title: '회원탈퇴',
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            '탈퇴하시는 이유를 알려주세요.',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 12),
          for (final reason in _reasons)
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(reason),
              trailing: _reason == reason ? const Icon(Icons.check) : null,
              onTap: () => setState(() => _reason = reason),
            ),
          const SizedBox(height: 12),
          const Text('회원 탈퇴 시 계정 정보가 정리돼요. 이 화면은 연습용이라 서버 삭제는 하지 않아요.'),
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            value: _agreed,
            onChanged: (value) => setState(() => _agreed = value ?? false),
            title: const Text('위 내용을 확인했고, 탈퇴에 동의합니다.'),
          ),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: canSubmit ? _withdraw : null,
            child: const Text('탈퇴하기'),
          ),
        ],
      ),
    );
  }
}

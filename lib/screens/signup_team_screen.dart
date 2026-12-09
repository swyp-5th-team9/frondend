import 'package:flutter/material.dart';

import '../models.dart';
import '../routes.dart';
import '../session.dart';
import '../widgets/page_scaffold.dart';

class SignupTeamScreen extends StatefulWidget {
  const SignupTeamScreen({super.key});

  @override
  State<SignupTeamScreen> createState() => _SignupTeamScreenState();
}

class _SignupTeamScreenState extends State<SignupTeamScreen> {
  final List<String> _selected = [];

  void _toggle(String team) {
    setState(() {
      if (_selected.contains(team)) {
        _selected.remove(team);
      } else {
        _selected.add(team);
      }
    });
  }

  void _next() {
    AppSession.instance.teams = List<String>.of(_selected);
    Navigator.pushNamed(context, Routes.signupComplete);
  }

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: '회원가입 2/3',
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '응원할 구단을 골라 주세요',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            const Text('여러 개를 고를 수 있어요.'),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final team in kboTeams)
                  FilterChip(
                    label: Text(team),
                    selected: _selected.contains(team),
                    onSelected: (_) => _toggle(team),
                  ),
              ],
            ),
            const Spacer(),
            FilledButton(
              onPressed: _selected.isEmpty ? null : _next,
              child: const Text('다음'),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}

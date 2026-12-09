import 'package:flutter/material.dart';

import '../models.dart';
import '../session.dart';
import '../widgets/page_scaffold.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late final TextEditingController _nickname;
  late List<String> _teams;

  @override
  void initState() {
    super.initState();
    final session = AppSession.instance;
    _nickname = TextEditingController(text: session.nickname);
    _teams = List<String>.of(session.teams);
  }

  @override
  void dispose() {
    _nickname.dispose();
    super.dispose();
  }

  void _save() {
    final name = _nickname.text.trim();
    if (name.isEmpty || _teams.isEmpty) return;
    AppSession.instance.updateProfile(nickname: name, teams: _teams);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final canSave = _nickname.text.trim().isNotEmpty && _teams.isNotEmpty;
    return PageScaffold(
      title: '프로필 수정',
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: _nickname,
            decoration: const InputDecoration(
              labelText: '닉네임',
              border: OutlineInputBorder(),
            ),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 24),
          const Text('응원 구단', style: TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final team in kboTeams)
                FilterChip(
                  label: Text(team),
                  selected: _teams.contains(team),
                  onSelected: (_) {
                    setState(() {
                      if (_teams.contains(team)) {
                        _teams.remove(team);
                      } else {
                        _teams.add(team);
                      }
                    });
                  },
                ),
            ],
          ),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: canSave ? _save : null,
            child: const Text('저장'),
          ),
        ],
      ),
    );
  }
}

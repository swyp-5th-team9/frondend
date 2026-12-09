import 'package:flutter/material.dart';

import '../models.dart';
import '../widgets/page_scaffold.dart';

// 안드로이드 필터는 탭으로 나뉘어 있다.
// 여기서는 한 페이지에 지역 / 영업 / 응원팀을 세로로 쌓아 두었다.
class FilterScreen extends StatefulWidget {
  const FilterScreen({super.key, required this.initial});

  final HomeFilter initial;

  @override
  State<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  late List<String> _teams;
  String? _region;
  late bool _openOnly;

  @override
  void initState() {
    super.initState();
    _teams = List<String>.of(widget.initial.teams);
    _region = widget.initial.region;
    _openOnly = widget.initial.openOnly;
  }

  void _toggleTeam(String team) {
    setState(() {
      if (_teams.contains(team)) {
        _teams.remove(team);
      } else {
        _teams.add(team);
      }
    });
  }

  void _reset() {
    setState(() {
      _teams = [];
      _region = null;
      _openOnly = false;
    });
  }

  void _apply() {
    Navigator.pop(
      context,
      HomeFilter(
        teams: List<String>.of(_teams),
        region: _region,
        openOnly: _openOnly,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: '필터',
      actions: [
        TextButton(onPressed: _reset, child: const Text('초기화')),
      ],
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                const _Heading('지역'),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final region in regions)
                      ChoiceChip(
                        label: Text(region),
                        selected: _region == region,
                        onSelected: (selected) {
                          setState(() => _region = selected ? region : null);
                        },
                      ),
                  ],
                ),
                const SizedBox(height: 24),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('영업 중인 펍만'),
                  value: _openOnly,
                  onChanged: (value) => setState(() => _openOnly = value),
                ),
                const SizedBox(height: 12),
                const _Heading('응원팀'),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final team in kboTeams)
                      FilterChip(
                        label: Text(team),
                        selected: _teams.contains(team),
                        onSelected: (_) => _toggleTeam(team),
                      ),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: FilledButton(
              onPressed: _apply,
              child: const Text('적용하기'),
            ),
          ),
        ],
      ),
    );
  }
}

class _Heading extends StatelessWidget {
  const _Heading(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        text,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
      ),
    );
  }
}

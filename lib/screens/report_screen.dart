import 'package:flutter/material.dart';

import '../widgets/page_scaffold.dart';

const _categories = ['펍 정보', '앱 오류', '기타'];

class ReportScreen extends StatefulWidget {
  const ReportScreen({super.key});

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  String? _category;
  final _detail = TextEditingController();

  @override
  void dispose() {
    _detail.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_category == null || _detail.text.trim().isEmpty) return;
    await showDialog<void>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('제보를 받았어요'),
          content: const Text('지금은 서버로 보내지 않고 화면만 닫혀요.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('확인'),
            ),
          ],
        );
      },
    );
    if (!mounted) return;
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final canSubmit = _category != null && _detail.text.trim().isNotEmpty;
    return PageScaffold(
      title: '제보하기',
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            '어떤 문제인가요?',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            children: [
              for (final category in _categories)
                ChoiceChip(
                  label: Text(category),
                  selected: _category == category,
                  onSelected: (_) => setState(() => _category = category),
                ),
            ],
          ),
          const SizedBox(height: 24),
          const Text(
            '자세히 알려주세요',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _detail,
            minLines: 4,
            maxLines: 6,
            decoration: const InputDecoration(
              hintText: '예: 영업시간이 실제와 달라요.',
              border: OutlineInputBorder(),
            ),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: canSubmit ? _submit : null,
            child: const Text('보내기'),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../widgets/page_scaffold.dart';

class _Notice {
  _Notice(this.title, this.body);

  final String title;
  final String body;
}

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final _items = <_Notice>[
    _Notice('경기 알림', '오늘 18:30 LG vs 두산'),
    _Notice('찜한 펍', '잠실 베이스캠프가 오늘 영업해요'),
    _Notice('모여볼', '스켈레톤용 알림 예시예요'),
  ];

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: '알림',
      body: _items.isEmpty
          ? const Center(child: Text('알림이 없어요'))
          : ListView.separated(
              itemCount: _items.length,
              separatorBuilder: (context, index) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final item = _items[index];
                return ListTile(
                  title: Text(item.title),
                  subtitle: Text(item.body),
                  trailing: IconButton(
                    onPressed: () => setState(() => _items.removeAt(index)),
                    icon: const Icon(Icons.close),
                  ),
                );
              },
            ),
    );
  }
}

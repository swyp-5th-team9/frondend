import 'package:flutter/material.dart';

import '../fake_data.dart';
import '../session.dart';
import '../widgets/page_scaffold.dart';

class PubDetailScreen extends StatelessWidget {
  const PubDetailScreen({super.key, required this.pubId});

  final String pubId;

  void _soon(BuildContext context, String label) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$label: 나중에 연결할 자리예요')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pub = findPub(pubId);
    if (pub == null) {
      return const PageScaffold(
        title: '펍',
        body: Center(child: Text('펍을 찾지 못했어요')),
      );
    }

    return ListenableBuilder(
      listenable: AppSession.instance,
      builder: (context, _) {
        final wished = AppSession.instance.isFavorite(pub.id);
        return PageScaffold(
          title: pub.name,
          actions: [
            IconButton(
              onPressed: () => _soon(context, '공유'),
              icon: const Icon(Icons.share_outlined),
            ),
          ],
          body: Column(
            children: [
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    Container(
                      height: 160,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: const Color(0xFFD9D4C8),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Text('사진 자리'),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      pub.name,
                      style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      children: [
                        for (final team in pub.teams) Chip(label: Text(team)),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(pub.openNow ? '영업 중 · ${pub.hours}' : '영업 종료 · ${pub.hours}'),
                    const SizedBox(height: 8),
                    Text(pub.address),
                    if (pub.phone != null) ...[
                      const SizedBox(height: 8),
                      Text(pub.phone!),
                    ],
                    const SizedBox(height: 16),
                    const Text(
                      '편의',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final item in pub.facilities) Chip(label: Text(item)),
                      ],
                    ),
                    const SizedBox(height: 16),
                    OutlinedButton.icon(
                      onPressed: () => AppSession.instance.toggleFavorite(pub.id),
                      icon: Icon(wished ? Icons.favorite : Icons.favorite_border),
                      label: Text(wished ? '찜 해제' : '찜하기'),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: pub.phone == null ? null : () => _soon(context, '전화'),
                        child: const Text('전화'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => _soon(context, '카카오맵'),
                        child: const Text('카카오맵'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: FilledButton(
                        onPressed: () => _soon(context, '네이버지도'),
                        child: const Text('네이버지도'),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

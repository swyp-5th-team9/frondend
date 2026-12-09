import 'package:flutter/material.dart';

import '../fake_data.dart';
import '../models.dart';
import '../routes.dart';
import '../widgets/pub_tile.dart';

// 지도 + 검색 + 필터. 지도 SDK 는 아직 없고, 색 상자 위에 펍 목록을 올려 두었다.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  HomeFilter _filter = const HomeFilter();

  Future<void> _openFilter() async {
    final result = await Navigator.pushNamed(
      context,
      Routes.filter,
      arguments: _filter,
    );
    if (!mounted || result is! HomeFilter) return;
    // setState 안에서 값을 바꾸면 이 화면만 다시 그려진다.
    setState(() => _filter = result);
  }

  void _openPub(String pubId) {
    Navigator.pushNamed(context, Routes.pub, arguments: pubId);
  }

  @override
  Widget build(BuildContext context) {
    final pubs = filterPubs(_filter);
    final teamLabel = _filter.teams.isEmpty ? '응원팀' : _filter.teams.join(', ');
    final regionLabel = _filter.region ?? '지역';

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 8, 0),
              child: Row(
                children: [
                  Expanded(
                    child: InkWell(
                      onTap: () => Navigator.pushNamed(context, Routes.search),
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        height: 48,
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: const Color(0xFFE4E2DC)),
                        ),
                        child: const Row(
                          children: [
                            Icon(Icons.search),
                            SizedBox(width: 8),
                            Text('펍 이름, 지역 검색'),
                          ],
                        ),
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      Navigator.pushNamed(context, Routes.notifications);
                    },
                    icon: const Icon(Icons.notifications_none),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 64,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                children: [
                  ActionChip(
                    avatar: const Icon(Icons.tune, size: 18),
                    label: const Text('필터'),
                    onPressed: _openFilter,
                  ),
                  const SizedBox(width: 8),
                  ActionChip(label: Text(teamLabel), onPressed: _openFilter),
                  const SizedBox(width: 8),
                  ActionChip(label: Text(regionLabel), onPressed: _openFilter),
                  if (_filter.openOnly) ...[
                    const SizedBox(width: 8),
                    const Chip(label: Text('영업 중')),
                  ],
                ],
              ),
            ),
            Expanded(
              child: Stack(
                children: [
                  Container(
                    width: double.infinity,
                    color: const Color(0xFFE7E4DC),
                    alignment: Alignment.center,
                    child: Text(
                      '지도 자리\n주변 펍 ${pubs.length}곳',
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 18),
                    ),
                  ),
                  Positioned(
                    right: 16,
                    bottom: 16,
                    child: Column(
                      children: [
                        FloatingActionButton.small(
                          heroTag: 'report',
                          onPressed: () {
                            Navigator.pushNamed(context, Routes.report);
                          },
                          child: const Icon(Icons.campaign_outlined),
                        ),
                        const SizedBox(height: 12),
                        FloatingActionButton.small(
                          heroTag: 'my-location',
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('내 위치는 나중에 연결할 자리예요')),
                            );
                          },
                          child: const Icon(Icons.my_location),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 220,
              child: pubs.isEmpty
                  ? const Center(child: Text('조건에 맞는 펍이 없어요'))
                  : ListView(
                      children: [
                        for (final pub in pubs)
                          PubTile(pub: pub, onTap: () => _openPub(pub.id)),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

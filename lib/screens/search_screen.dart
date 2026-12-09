import 'package:flutter/material.dart';

import '../fake_data.dart';
import '../routes.dart';
import '../widgets/page_scaffold.dart';
import '../widgets/pub_tile.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final query = _controller.text;
    final pubs = searchPubs(query);

    return PageScaffold(
      title: '검색',
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _controller,
              autofocus: true,
              decoration: const InputDecoration(
                hintText: '펍 이름, 구단, 주소',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (_) => setState(() {}),
            ),
          ),
          Expanded(
            child: query.trim().isEmpty
                ? const Center(child: Text('검색어를 입력해 주세요'))
                : pubs.isEmpty
                    ? const Center(child: Text('검색 결과가 없어요'))
                    : ListView(
                        children: [
                          for (final pub in pubs)
                            PubTile(
                              pub: pub,
                              onTap: () {
                                Navigator.pushNamed(
                                  context,
                                  Routes.pub,
                                  arguments: pub.id,
                                );
                              },
                            ),
                        ],
                      ),
          ),
        ],
      ),
    );
  }
}

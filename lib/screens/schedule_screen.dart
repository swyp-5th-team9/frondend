import 'package:flutter/material.dart';

import '../fake_data.dart';
import '../models.dart';
import '../widgets/page_scaffold.dart';

const _weekdays = ['월', '화', '수', '목', '금', '토', '일'];

class ScheduleScreen extends StatefulWidget {
  const ScheduleScreen({super.key});

  @override
  State<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends State<ScheduleScreen> {
  late DateTime _selectedDay;
  late List<DateTime> _week;
  String _team = '전체';

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    _selectedDay = today;
    // 오늘부터 일주일. 날짜를 골라도 칸 순서는 그대로 둔다.
    _week = [
      for (var offset = 0; offset < 7; offset++) today.add(Duration(days: offset)),
    ];
  }

  List<Game> get _games {
    final result = <Game>[];
    for (final game in fakeGames) {
      if (!isSameDay(game.date, _selectedDay)) continue;
      if (_team != '전체' && game.home != _team && game.away != _team) continue;
      result.add(game);
    }
    return result;
  }

  @override
  Widget build(BuildContext context) {
    final games = _games;
    return PageScaffold(
      title: '경기일정',
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            '${_selectedDay.month}월',
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 72,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                for (final day in _week)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text('${day.month}/${day.day}\n${_weekdays[day.weekday - 1]}'),
                      selected: isSameDay(day, _selectedDay),
                      onSelected: (_) {
                        setState(() {
                          _selectedDay = DateTime(day.year, day.month, day.day);
                        });
                      },
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            '우천 취소는 이 초안에 없어요. 방문 전 KBO 공지를 확인하면 됩니다.',
            style: TextStyle(fontSize: 12, color: Colors.black54),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 48,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                for (final team in ['전체', ...kboTeams])
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(team),
                      selected: _team == team,
                      onSelected: (_) => setState(() => _team = team),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          if (games.isEmpty)
            const Padding(
              padding: EdgeInsets.only(top: 32),
              child: Center(child: Text('이 날짜에는 경기가 없어요')),
            )
          else
            for (final game in games)
              Card(
                child: ListTile(
                  title: Text('${game.away} vs ${game.home}'),
                  subtitle: Text('${game.time} · ${game.stadium}'),
                ),
              ),
        ],
      ),
    );
  }
}

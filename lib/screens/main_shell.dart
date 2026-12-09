import 'package:flutter/material.dart';

import 'home_screen.dart';
import 'my_page_screen.dart';
import 'schedule_screen.dart';

// 하단 탭 3개. 안드로이드 MainTab 과 같다. 홈 / 경기일정 / 마이.
// IndexedStack 은 세 화면을 겹쳐 두고, 고른 것만 보여 준다.
// 탭을 바꿔도 각 화면이 기억하던 내용(고른 날짜 등)이 남는다.
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _index,
        children: const [
          HomeScreen(),
          ScheduleScreen(),
          MyPageScreen(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (index) => setState(() => _index = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.map_outlined),
            selectedIcon: Icon(Icons.map),
            label: '홈',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_month_outlined),
            selectedIcon: Icon(Icons.calendar_month),
            label: '경기일정',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: '마이',
          ),
        ],
      ),
    );
  }
}

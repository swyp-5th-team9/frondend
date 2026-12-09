// 화면에 보여줄 데이터의 모양.
// 안드로이드의 data class 와 같은 역할이고, 지금은 서버 응답 대신 직접 채워 쓴다.

const kboTeams = <String>[
  'LG',
  '두산',
  'KT',
  'SSG',
  'NC',
  'KIA',
  '롯데',
  '삼성',
  '한화',
  '키움',
];

const regions = <String>['강남', '마포', '송파', '수원', '부산'];

class Pub {
  const Pub({
    required this.id,
    required this.name,
    required this.address,
    required this.region,
    required this.hours,
    required this.phone,
    required this.teams,
    required this.openNow,
    required this.facilities,
  });

  final String id;
  final String name;
  final String address;
  final String region;
  final String hours;
  final String? phone;
  final List<String> teams;
  final bool openNow;
  final List<String> facilities;
}

class Game {
  const Game({
    required this.id,
    required this.date,
    required this.away,
    required this.home,
    required this.time,
    required this.stadium,
  });

  final String id;
  final DateTime date;
  final String away;
  final String home;
  final String time;
  final String stadium;
}

// 홈 필터에서 골랐다가, 적용 버튼을 누르면 홈으로 들고 돌아가는 값.
class HomeFilter {
  const HomeFilter({
    this.teams = const [],
    this.region,
    this.openOnly = false,
  });

  final List<String> teams;
  final String? region;
  final bool openOnly;

  bool get hasAny => teams.isNotEmpty || region != null || openOnly;
}

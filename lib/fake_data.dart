import 'models.dart';

// API 자리에 넣어 둔 가짜 목록.
// 화면이 어떻게 이어지는지 먼저 보고, 나중에 이 함수들만 서버 호출로 바꾸면 된다.

const fakePubs = <Pub>[
  Pub(
    id: '1',
    name: '잠실 베이스캠프',
    address: '서울 송파구 올림픽로 123',
    region: '송파',
    hours: '16:00 - 01:00',
    phone: '02-123-4567',
    teams: ['LG', '두산'],
    openNow: true,
    facilities: ['대형 스크린', '단체석', '응원 가능'],
  ),
  Pub(
    id: '2',
    name: '홍대 나인스',
    address: '서울 마포구 와우산로 45',
    region: '마포',
    hours: '15:00 - 24:00',
    phone: '02-987-6543',
    teams: ['키움', 'LG'],
    openNow: true,
    facilities: ['멀티 TV', '치킨'],
  ),
  Pub(
    id: '3',
    name: '강남 타이거',
    address: '서울 강남구 테헤란로 10',
    region: '강남',
    hours: '17:00 - 02:00',
    phone: null,
    teams: ['KIA'],
    openNow: false,
    facilities: ['단독 룸'],
  ),
  Pub(
    id: '4',
    name: '광안 자이언츠',
    address: '부산 수영구 광안해변로 7',
    region: '부산',
    hours: '15:00 - 01:00',
    phone: '051-555-0101',
    teams: ['롯데'],
    openNow: true,
    facilities: ['테라스', '생맥주'],
  ),
  Pub(
    id: '5',
    name: '수원 위즈홀',
    address: '경기 수원시 팔달구 인계로 20',
    region: '수원',
    hours: '16:00 - 24:00',
    phone: '031-222-3333',
    teams: ['KT'],
    openNow: false,
    facilities: ['주차'],
  ),
];

final DateTime _today = DateTime.now();

DateTime dayFromToday(int offset) {
  final base = DateTime(_today.year, _today.month, _today.day);
  return base.add(Duration(days: offset));
}

final fakeGames = <Game>[
  Game(
    id: 'g1',
    date: dayFromToday(0),
    away: 'LG',
    home: '두산',
    time: '18:30',
    stadium: '잠실',
  ),
  Game(
    id: 'g2',
    date: dayFromToday(0),
    away: 'KIA',
    home: '롯데',
    time: '18:30',
    stadium: '광주',
  ),
  Game(
    id: 'g3',
    date: dayFromToday(1),
    away: '삼성',
    home: '한화',
    time: '18:30',
    stadium: '대구',
  ),
];

Pub? findPub(String id) {
  for (final pub in fakePubs) {
    if (pub.id == id) return pub;
  }
  return null;
}

bool isSameDay(DateTime a, DateTime b) {
  return a.year == b.year && a.month == b.month && a.day == b.day;
}

List<Pub> filterPubs(HomeFilter filter) {
  final result = <Pub>[];
  for (final pub in fakePubs) {
    if (filter.openOnly && !pub.openNow) continue;
    if (filter.region != null && pub.region != filter.region) continue;
    if (filter.teams.isNotEmpty && !_sharesTeam(pub, filter.teams)) continue;
    result.add(pub);
  }
  return result;
}

bool _sharesTeam(Pub pub, List<String> selected) {
  for (final team in pub.teams) {
    if (selected.contains(team)) return true;
  }
  return false;
}

List<Pub> searchPubs(String query) {
  final text = query.trim();
  if (text.isEmpty) return const [];
  final result = <Pub>[];
  for (final pub in fakePubs) {
    final haystack = '${pub.name} ${pub.address} ${pub.teams.join(' ')}';
    if (haystack.contains(text)) result.add(pub);
  }
  return result;
}

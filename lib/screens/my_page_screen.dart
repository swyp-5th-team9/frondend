import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../fake_data.dart';
import '../models.dart';
import '../routes.dart';
import '../session.dart';
import '../widgets/page_scaffold.dart';

class MyPageScreen extends StatefulWidget {
  const MyPageScreen({super.key});

  @override
  State<MyPageScreen> createState() => _MyPageScreenState();
}

class _MyPageScreenState extends State<MyPageScreen> {
  bool _notificationOn = true;

  Future<void> _copyEmail() async {
    await Clipboard.setData(const ClipboardData(text: 'moyeoball@gmail.com'));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('문의 이메일을 복사했어요')),
    );
  }

  void _logout() {
    AppSession.instance.logout();
    Navigator.pushNamedAndRemoveUntil(context, Routes.login, (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: AppSession.instance,
      builder: (context, _) {
        final session = AppSession.instance;
        final favorites = <Pub>[];
        for (final id in session.favoriteIds) {
          final pub = findPub(id);
          if (pub != null) favorites.add(pub);
        }

        return PageScaffold(
          title: '마이페이지',
          actions: [
            IconButton(
              onPressed: () => Navigator.pushNamed(context, Routes.notifications),
              icon: const Icon(Icons.notifications_none),
            ),
          ],
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(
                  session.nickname.isEmpty ? '닉네임 없음' : session.nickname,
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                ),
                subtitle: Text(
                  session.loginProvider.isEmpty
                      ? '소셜 로그인 전'
                      : '${session.loginProvider}로 시작',
                ),
                trailing: TextButton(
                  onPressed: () => Navigator.pushNamed(context, Routes.editProfile),
                  child: const Text('수정'),
                ),
              ),
              const SizedBox(height: 8),
              const Text('응원 구단', style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              Text(session.teams.isEmpty ? '아직 없어요' : session.teams.join(', ')),
              const SizedBox(height: 24),
              Row(
                children: [
                  const Expanded(
                    child: Text('찜한 펍', style: TextStyle(fontWeight: FontWeight.w600)),
                  ),
                  TextButton(
                    onPressed: () => Navigator.pushNamed(context, Routes.favorites),
                    child: const Text('전체보기'),
                  ),
                ],
              ),
              if (favorites.isEmpty)
                const Text('아직 찜한 펍이 없어요')
              else
                for (final pub in favorites.take(3))
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(pub.name),
                    subtitle: Text(pub.region),
                    onTap: () {
                      Navigator.pushNamed(context, Routes.pub, arguments: pub.id);
                    },
                  ),
              const SizedBox(height: 24),
              const Text('설정', style: TextStyle(fontWeight: FontWeight.w600)),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('제보하기'),
                subtitle: const Text('잘못된 정보, 앱 오류 신고'),
                onTap: () => Navigator.pushNamed(context, Routes.report),
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('알림 설정'),
                subtitle: const Text('화면용 스위치. 실제 권한은 아직 없어요'),
                value: _notificationOn,
                onChanged: (value) => setState(() => _notificationOn = value),
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('로그아웃'),
                onTap: _logout,
              ),
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () => Navigator.pushNamed(context, Routes.withdraw),
                  child: const Text('회원탈퇴'),
                ),
              ),
              const SizedBox(height: 12),
              Center(
                child: TextButton(
                  onPressed: _copyEmail,
                  child: const Text('문의: moyeoball@gmail.com'),
                ),
              ),
              const Center(child: Text('모여볼 스켈레톤')),
            ],
          ),
        );
      },
    );
  }
}

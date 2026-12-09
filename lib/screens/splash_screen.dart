import 'package:flutter/material.dart';

import '../routes.dart';
import '../session.dart';

// 앱을 켜면 잠깐 보이는 첫 화면.
// StatefulWidget 은 시간이 지나거나 버튼을 눌러 내용이 바뀔 수 있는 화면이다.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future<void>.delayed(const Duration(milliseconds: 600), _goNext);
  }

  void _goNext() {
    // 화면이 이미 닫혔으면 이동하지 않는다.
    if (!mounted) return;
    final next = AppSession.instance.loggedIn ? Routes.main : Routes.login;
    Navigator.pushReplacementNamed(context, next);
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xFF303339),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '모여볼',
              style: TextStyle(
                color: Colors.white,
                fontSize: 40,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 12),
            Text(
              '같은 팀을 응원하는 펍을 찾아요',
              style: TextStyle(color: Colors.white70),
            ),
          ],
        ),
      ),
    );
  }
}

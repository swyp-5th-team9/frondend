import 'package:flutter/material.dart';

import 'models.dart';
import 'routes.dart';
import 'screens/screens.dart';
import 'theme.dart';

class MoyeoballApp extends StatelessWidget {
  const MoyeoballApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '모여볼',
      theme: appTheme,
      debugShowCheckedModeBanner: false,
      initialRoute: Routes.splash,
      onGenerateRoute: generateRoute,
    );
  }
}

// 주소(Routes)가 오면 그 화면에 해당하는 위젯을 만든다.
// arguments 는 화면으로 들고 가는 추가 값이다. 펍 id, 현재 필터 같은 것.
Route<dynamic> generateRoute(RouteSettings settings) {
  switch (settings.name) {
    case Routes.splash:
      return _page(const SplashScreen());
    case Routes.login:
      return _page(const LoginScreen());
    case Routes.signupNickname:
      return _page(const SignupNicknameScreen());
    case Routes.signupTeam:
      return _page(const SignupTeamScreen());
    case Routes.signupComplete:
      return _page(const SignupCompleteScreen());
    case Routes.main:
      return _page(const MainShell());
    case Routes.search:
      return _page(const SearchScreen());
    case Routes.filter:
      final current = settings.arguments as HomeFilter? ?? const HomeFilter();
      return _page(FilterScreen(initial: current));
    case Routes.pub:
      final pubId = settings.arguments as String;
      return _page(PubDetailScreen(pubId: pubId));
    case Routes.notifications:
      return _page(const NotificationScreen());
    case Routes.favorites:
      return _page(const FavoriteScreen());
    case Routes.editProfile:
      return _page(const EditProfileScreen());
    case Routes.report:
      return _page(const ReportScreen());
    case Routes.withdraw:
      return _page(const WithdrawScreen());
    default:
      return _page(const SplashScreen());
  }
}

MaterialPageRoute<T> _page<T>(Widget child) {
  return MaterialPageRoute<T>(builder: (_) => child);
}

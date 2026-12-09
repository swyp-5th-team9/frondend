import 'package:flutter/foundation.dart';

// 로그인 동안 앱이 기억할 값.
// 지금은 메모리에만 있다. 앱을 끄면 사라진다.
// 나중에는 이 자리에 서버 토큰, 닉네임 API 를 넣으면 된다.
//
// 화면은 ListenableBuilder(listenable: AppSession.instance) 로 감싼다.
// notifyListeners() 가 호출되면 그 화면이 다시 그려진다.
class AppSession extends ChangeNotifier {
  AppSession._();

  static final instance = AppSession._();

  bool loggedIn = false;
  String nickname = '';
  String loginProvider = '';
  List<String> teams = [];
  final List<String> favoriteIds = [];

  bool isFavorite(String pubId) => favoriteIds.contains(pubId);

  void toggleFavorite(String pubId) {
    if (favoriteIds.contains(pubId)) {
      favoriteIds.remove(pubId);
    } else {
      favoriteIds.add(pubId);
    }
    notifyListeners();
  }

  void updateProfile({required String nickname, required List<String> teams}) {
    this.nickname = nickname;
    this.teams = List<String>.of(teams);
    notifyListeners();
  }

  void completeSignup() {
    loggedIn = true;
    notifyListeners();
  }

  void logout() {
    loggedIn = false;
    nickname = '';
    loginProvider = '';
    teams = [];
    favoriteIds.clear();
    notifyListeners();
  }
}

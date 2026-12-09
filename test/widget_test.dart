import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moyeoball/app.dart';

void main() {
  testWidgets('스플래시 다음에 로그인 화면이 나온다', (tester) async {
    await tester.pumpWidget(const MoyeoballApp());
    expect(find.text('모여볼'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 700));
    await tester.pumpAndSettle();

    expect(find.text('네이버로 시작하기'), findsOneWidget);
    expect(find.text('카카오로 시작하기'), findsOneWidget);
  });
}

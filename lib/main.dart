import 'package:flutter/material.dart';
import 'package:mobile_notes/main_page/main_page.dart';

import 'package:flutter/gestures.dart';

// 마우스로 터치 스크롤 동작
class MobileScrollBehavior extends MaterialScrollBehavior {
  @override
  Set<PointerDeviceKind> get dragDevices => {
    PointerDeviceKind.touch,
    PointerDeviceKind.mouse,
  };
}

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '모바일 UI/UX 프로젝트 | C077032 조형구',
      scrollBehavior: MobileScrollBehavior(),
      theme: ThemeData(
        primaryColor: Colors.red,
        colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.red),
      ),
      home: Scaffold(body: MainPage()),
    );
  }
}

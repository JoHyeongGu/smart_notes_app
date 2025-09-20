import 'package:flutter/material.dart';
import 'package:mobile_notes/main_page/screen_box.dart';
import 'package:mobile_notes/main_page/page_control_region.dart';
import 'package:mobile_notes/screen_designs/main_page/main_page_design.dart';
import 'package:mobile_notes/screen_designs/memo_page/memo_page_design.dart';
import 'package:mobile_notes/screen_designs/robot_page/robot_page_design.dart';
import 'package:mobile_notes/widgets/txt.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  late PageController pageController;
  late Map<Widget, List<Txt>> _content;

  @override
  void initState() {
    super.initState();
    pageController = PageController();
    _content = {
      MainPageDesign(pageController): [
        Txt("메인 페이지", size: 35),
        Txt("1. 시간표 커스텀", size: 25, padding: EdgeInsets.only(top: 15)),
        Txt(
          "우측 상단의 시간표 이름이 적힌 버튼을 눌러서 여러 개의 시간표 Preset들을 미리 만들어서 저장 할 수 있다.\n"
          "또한, 시간표 안에 담긴 '일정 블록'을 길게 누르고 드래그하면 다른 칸으로 일정을 옮길 수 있다.\n"
          "'일정 블록'을 두 번 클릭하면 해당 일정에 대한 정보를 수정할 수 있으며,\n"
          "한 번 클릭 시, 해당 일정 시간에 작성된 메모들이 모아져 있는 페이지로 갈 수 있다.\n"
          "시간표의 빈칸을 한 번 클릭하면 새로운 일정 블록을 생성할 수도 있다.\n"
          "(메모지들이 모여 있는 페이지에 갔을 때 시간표 이름 버튼을 누르면 다시 시간표 페이지로 돌아간다.)",
          size: 24,
        ),
        Txt("2. 오늘 하루를 시각적으로 표현", size: 25, padding: EdgeInsets.only(top: 20)),
        Txt(
          "오늘 날짜인 요일 칸은 노란색으로 강조되어 표시되고\n"
          "요일 위에 있는 해 아이콘은 한 시간마다 옆으로 이동하며 24시간이 지나면 다음 칸으로 이동한다.\n"
          "또한, 저녁 7시 이후가 되면 '해 아이콘'이 '달 아이콘'으로 바뀌도록 하여\n앱의 분위기를 조금이라도 더 다채롭게 하기 위해 노력하였다.\n"
          "(현재는 애니메이션을 보이기 위해 1초마다 움직이게 설정해놓았다.)",
          size: 24,
        ),
        Txt("3. 남은 과제 바로 확인", size: 25, padding: EdgeInsets.only(top: 20)),
        Txt(
          "To-do List를 만들어 과제 항목을 저장할 수 있도록 구성하였다.\n"
          "메인 페이지 하단에 위치한 노트 모양의 과제 영역에는 아직 수행하지 않은 과제들만 골라서 볼 수 있고\n"
          "전체 과제 중 수행 완료한 과제의 비율을 계산하여 체력바 처럼 진행률을 확인할 수도 있다.\n"
          "또한, 과제 영역을 위로 드래그하면 To-do List를 관리하는 페이지인 '업무 표지'로 들어 갈 수 있다.\n"
          "('업무 표지' 최상단을 아래로 드래그하면 다시 메인페이지로 돌아올 수 있다.)",
          size: 24,
        ),
        Txt("4. 다른 페이지로 이동", size: 25, padding: EdgeInsets.only(top: 20)),
        Txt(
          "로봇 아이콘이 새겨진 버튼을 클릭하면 챗봇 시스템이 있는 페이지로,\n"
          "가장 오른쪽에 있는 Note Plus Icon이 새겨진 버튼을 클릭하면 새노트 작성 페이지로 이동한다.\n"
          "또한, 노트들이 모여있는 페이지에서 노트를 한 번 클릭하면 해당 노트를 편집하는 페이지로 이동한다.",
          size: 24,
        ),
      ],
      RobotPageDesign(pageController): [
        Txt("챗봇 학습 페이지", size: 35),
        Txt(
          "정리했던 내용들을 학습한 인공지능과 대화를 하며 모르는 것을 물어볼 수도 있으며\n"
          "예상 출제 문제를 내볼 수 있고\n"
          "답변이 참고된 문서(메모)들을 리스트로 보여줌으로써 사용자가 썼던 원본 메모를 다시 보며 복습할 수도 있다.\n"
          "(로봇 뒤에 있는 책장이나 앱의 로고가 있는 상단 부분을 클릭하면 다시 메인 페이지로 돌아갈 수 있다.)",
          size: 24,
          padding: EdgeInsets.only(top: 20),
        ),
      ],
      MemoPageDesign(pageController): [
        Txt("메모 작성/편집 페이지", size: 35),
        Txt(
          "화면 하단에서 메모를 작성할 도구들을 선택하여 콘텐츠들을 작성할 수 있다.\n"
          "기본적으로, 텍스트 버튼을 누르고 원하는 곳에 드래그하여 텍스트 박스를 삽입하여 글씨를 작성할 수 있고\n"
          "손글씨 버튼을 누르면 터치한 곳에 글씨를 쓸 수 있다.\n"
          "이미지 버튼을 누르면 갤러리에 저장되어 있는 이미지를 선택하여 삽입하고 위치와 크기를 조정할 수 있으며,\n"
          "카메라 버튼을 누르면 바로 사진을 찍어서 첨부할 수도 있다.\n"
          "추가적으로, AI 버튼을 누르고 원하는 이미지의 설명을 프롬프트로 작성하면\n이미지가 생성되어 원하는 크기와 위치에 첨부할 수도 있다.\n",
          size: 24,
          padding: EdgeInsets.only(top: 20),
        ),
        Txt(
          "(AI 버튼 클릭 -> 입력칸만 있는 Dialog 생성 -> 텍스트 입력 후 제출 버튼 클릭 -> 이미지 생성 로딩 -> 일반 갤러리 이미지 삽입과 동일한 방식)",
          size: 24,
          padding: EdgeInsets.only(top: 5),
        ),
      ],
    };
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  final Widget _title = Column(
    children: [
      Txt("모바일UI/UX프로젝트", size: 15),
      Transform.translate(
        offset: const Offset(0, -10),
        child: Txt("UserFlow Package", size: 30),
      ),
    ],
  );

  Widget screenList(BuildContext context) {
    double itemRatio = 720 / 1544;
    double itemHeight = MediaQuery.of(context).size.height * 0.85;
    double itemWidth = itemHeight * itemRatio;
    return SizedBox(
      height: itemHeight,
      child: PageView(
        controller: pageController,
        physics: NeverScrollableScrollPhysics(),
        scrollDirection: Axis.horizontal,
        children: _content.entries
            .map(
              (entry) => ScreenBox(
                entry.key,
                width: itemWidth,
                height: itemHeight,
                turnOnAnimation: entry.key == _content.keys.first,
                description: entry.value,
              ),
            )
            .toList(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Stack(
        children: [
          Column(
            spacing: 10,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [_title, screenList(context)],
          ),
          Positioned(
            bottom: 0,
            child: PageControlRegion(
              count: _content.length,
              controller: pageController,
            ),
          ),
        ],
      ),
    );
  }
}

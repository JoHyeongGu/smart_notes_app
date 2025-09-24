import 'package:flutter/material.dart';
import 'package:mobile_notes/main_page/persona_page.dart';
import 'package:mobile_notes/main_page/screen_box.dart';
import 'package:mobile_notes/main_page/page_control_region.dart';
import 'package:mobile_notes/main_page/zoomable_image.dart';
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
  late Map<Widget, List<Widget>> _content;

  @override
  void initState() {
    super.initState();
    pageController = PageController();
    _content = {
      MainPageDesign(pageController): [
        Txt("Main Page", size: 35),
        Txt("1. 시간표 커스텀", size: 22, padding: EdgeInsets.only(top: 15)),
        ZoomableImage("timetable_userflow.png"),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Txt("변동적인 시간표도 손쉽게 변경가능한 커스텀 시간표", size: 18),
        ),
        Txt("2. To-Do List 기능", size: 22, padding: EdgeInsets.only(top: 10)),
        Row(
          spacing: 10,
          children: [
            ZoomableImage("task_list.gif", width: 45, height: 100),
            Flexible(
              child: Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Txt(
                  "화면 아래에 위치한 노트 모양 영역을 위로 드래그하면 To-Do 리스트 확인 가능\n"
                  "드래그로 올리기 전, 수행하지 않은 Task들만 확인 할 수 있고,\n"
                  "전체 과제 중 수행되지 않은 과제 비율을 계산한 진행 바도 확인할 수 있다.",
                  size: 18,
                ),
              ),
            ),
          ],
        ),
        Txt("3. 현재 시간에 대한 시각적 표현", size: 22, padding: EdgeInsets.only(top: 20)),
        ZoomableImage("time_icon_code.png", height: 140, width: 200),
        Padding(
          padding: const EdgeInsets.only(left: 10, bottom: 5),
          child: Txt(
            "해/달 Icon이 1초마다(실제 제품에서는 1시간) 움직이는 것을 정의한 코드",
            color: Colors.grey,
            size: 13,
          ),
        ),
        Txt(
          " 시각적으로 현재 내가 어느 시간에 있는지 직관적으로 보이기 위하여\n"
          "현재 요일에 해당하는 부분만 노란색(주황색)으로 강조하였다.\n"
          "또한 한 시간마다 움직이는 Icon을 두어 하루 중 어느 시점에 있는지도 표현하였다.\n"
          "(현재는 애니메이션을 보이기 위해 1초마다 움직이게 설정해놓았다.)",
          size: 18,
        ),
        Txt("페이지 네비게이션", size: 22, padding: EdgeInsets.only(top: 20)),
        ZoomableImage(
          "navigation.png",
          height: 700,
          radius: BorderRadius.circular(10),
        ),
      ],
      RobotPageDesign(pageController): [
        Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Txt("챗봇 학습 페이지", size: 35),
        ),
        ZoomableImage("chatbot_userflow.png", width: 400),
        Sentence("정리했던 필기 내용들을 기반으로 질문이 가능한 챗봇 시스템"),
        Sentence("정리된 내용을 기반으로 한 예상 문제 출제"),
        Sentence("답변 생성에 참고된 문서들을 함께 첨부 (원본 노트 재검토)"),
      ],
      MemoPageDesign(pageController): [
        Txt("메모 작성/편집 페이지", size: 35),
        Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: ZoomableImage("memo_userflow.png", width: 600),
        ),
        Sentence("화면 하단의 아이콘 버튼들을 선택하여 메모 작성 방식 선택"),
        Sentence("텍스트 박스 생성하여 원하는 곳에 텍스트 작성"),
        Sentence("펜을 이용해 손글씨 작성"),
        Sentence("프롬프트 작성을 통해 이미지 생성"),
        Sentence("갤러리 혹은 카메라 앱을 통해 이미지 첨부"),
        Sentence("AI 요약 버튼을 통해 현재 노트 내용 요약 기능"),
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
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.85,
      child: PageView(
        controller: pageController,
        physics: NeverScrollableScrollPhysics(),
        scrollDirection: Axis.horizontal,
        children: [
          ..._content.entries.map(
            (entry) => ScreenBox(
              entry.key,
              turnOnAnimation: entry.key == _content.keys.first,
              description: entry.value,
            ),
          ),
          PersonaPage(),
        ].toList(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 40),
            child: SingleChildScrollView(
              child: Column(
                spacing: 10,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [_title, screenList(context)],
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            child: PageControlRegion(
              count: _content.length + 1,
              controller: pageController,
            ),
          ),
        ],
      ),
    );
  }
}

class Sentence extends StatelessWidget {
  final String txt;
  const Sentence(this.txt, {super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 10,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 5,
          height: 5,
          margin: EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(100),
            color: Colors.black,
          ),
        ),
        Flexible(child: Txt(txt, size: 20)),
      ],
    );
  }
}

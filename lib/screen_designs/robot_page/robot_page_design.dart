import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:mobile_notes/widgets/txt.dart';

class RobotPageDesign extends StatefulWidget {
  final PageController headController;
  const RobotPageDesign(this.headController, {super.key});

  @override
  State<RobotPageDesign> createState() => _RobotPageDesignState();
}

class _RobotPageDesignState extends State<RobotPageDesign> {
  late ScrollController scrollController;

  @override
  void initState() {
    super.initState();
    scrollController = ScrollController();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      scrollController.jumpTo(scrollController.position.maxScrollExtent);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 30),
      child: LayoutBuilder(
        builder: (context, constraints) {
          return ColoredBox(
            color: Colors.white,
            child: Stack(
              children: [
                Align(
                  alignment: Alignment.topLeft,
                  child: IconButton(
                    onPressed: () {
                      widget.headController.animateToPage(
                        0,
                        duration: Duration(seconds: 1),
                        curve: Curves.easeInOutCirc,
                      );
                    },
                    icon: Icon(
                      Icons.arrow_back_ios,
                      size: constraints.maxWidth * 0.06,
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.topCenter,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Image.asset("assets/freenote_logo.png", height: 35),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    widget.headController.animateToPage(
                      0,
                      duration: Duration(seconds: 1),
                      curve: Curves.easeInOutCirc,
                    );
                  },
                ),
                Padding(
                  padding: EdgeInsets.only(top: constraints.maxHeight * 0.07),
                  child: Stack(
                    children: [
                      Align(
                        alignment: Alignment.topCenter,
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            spacing: 0,
                            children: List.filled(
                              3,
                              GestureDetector(
                                onTap: () {
                                  widget.headController.animateToPage(
                                    0,
                                    duration: Duration(seconds: 1),
                                    curve: Curves.easeInOutCirc,
                                  );
                                },
                                child: Image.asset(
                                  "assets/3d-books.png",
                                  width: constraints.maxWidth * 0.4,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Align(
                        alignment: Alignment.bottomCenter,
                        child: Container(
                          width: constraints.maxWidth,
                          height: double.infinity,
                          margin: EdgeInsets.only(
                            top: constraints.maxHeight * 0.175,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.grey[300],
                            borderRadius: BorderRadius.circular(15),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withValues(alpha: 0.7),
                                blurRadius: 10,
                              ),
                            ],
                          ),
                          child: Padding(
                            padding: EdgeInsets.only(
                              top: constraints.maxHeight * 0.05,
                            ),
                            child: Stack(
                              children: [
                                SingleChildScrollView(
                                  controller: scrollController,
                                  child: Column(
                                    spacing: constraints.maxHeight * 0.02,
                                    children: [
                                      Row(
                                        children: [
                                          Container(
                                            decoration: BoxDecoration(
                                              color: Colors.grey[600],
                                              borderRadius:
                                                  BorderRadius.circular(15),
                                            ),
                                            margin: EdgeInsets.symmetric(
                                              horizontal:
                                                  constraints.maxWidth * 0.02,
                                            ),
                                            padding: EdgeInsets.symmetric(
                                              vertical: 10,
                                              horizontal: 15,
                                            ),
                                            child: Txt(
                                              "(환영 메세지)",
                                              color: Colors.white,
                                              size:
                                                  constraints.maxWidth * 0.038,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        children: [
                                          Container(
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius:
                                                  BorderRadius.circular(15),
                                            ),
                                            margin: EdgeInsets.symmetric(
                                              horizontal:
                                                  constraints.maxWidth * 0.02,
                                            ),
                                            padding: EdgeInsets.symmetric(
                                              vertical: 10,
                                              horizontal: 15,
                                            ),
                                            child: Txt(
                                              "~~ 수업에 나왔던 내용인데 ~~가 뭐였지?",
                                              size:
                                                  constraints.maxWidth * 0.038,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Align(
                                            alignment: Alignment.centerLeft,
                                            child: Container(
                                              decoration: BoxDecoration(
                                                color: Colors.grey[600],
                                                borderRadius:
                                                    BorderRadius.circular(15),
                                              ),
                                              margin: EdgeInsets.symmetric(
                                                horizontal:
                                                    constraints.maxWidth * 0.02,
                                              ),
                                              padding: EdgeInsets.symmetric(
                                                vertical: 10,
                                                horizontal: 15,
                                              ),
                                              child: Txt(
                                                "...는 ...입니다.\n예외적인 상황으로는 ...때가 있는데 ...해야 하고\n이를 참고하여 ... 해야 합니다.\n추가적으로, ...하므로 이 상황에는 ...하게 됩니다.\n다음은 예시 자료입니다.\n...",
                                                color: Colors.white,
                                                size:
                                                    constraints.maxWidth *
                                                    0.038,
                                              ),
                                            ),
                                          ),
                                          Container(
                                            margin: EdgeInsets.only(
                                              left: constraints.maxWidth * 0.02,
                                              top: constraints.maxWidth * 0.02,
                                            ),
                                            width: constraints.maxWidth * 0.75,
                                            child: SingleChildScrollView(
                                              scrollDirection: Axis.horizontal,
                                              child: Row(
                                                spacing:
                                                    constraints.maxWidth * 0.02,
                                                children:
                                                    [
                                                          "2025.2주차 수업 필기",
                                                          "..주차 회의록",
                                                          "..정리 내용 개념 정리",
                                                          "..주차 필기",
                                                          "..주차 필기",
                                                          "..주차 필기",
                                                          "..주차 필기",
                                                        ]
                                                        .map(
                                                          (memo) => Container(
                                                            padding: EdgeInsets.symmetric(
                                                              vertical:
                                                                  constraints
                                                                      .maxHeight *
                                                                  0.005,
                                                              horizontal:
                                                                  constraints
                                                                      .maxWidth *
                                                                  0.03,
                                                            ),
                                                            decoration:
                                                                BoxDecoration(
                                                                  color: Colors
                                                                      .grey,
                                                                  borderRadius:
                                                                      BorderRadius.circular(
                                                                        6,
                                                                      ),
                                                                ),
                                                            child: Txt(
                                                              memo,
                                                              size:
                                                                  constraints
                                                                      .maxWidth *
                                                                  0.03,
                                                              color:
                                                                  Colors.white,
                                                            ),
                                                          ),
                                                        )
                                                        .toList(),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        children: [
                                          Container(
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius:
                                                  BorderRadius.circular(15),
                                            ),
                                            margin: EdgeInsets.symmetric(
                                              horizontal:
                                                  constraints.maxWidth * 0.02,
                                            ),
                                            padding: EdgeInsets.symmetric(
                                              vertical: 10,
                                              horizontal: 15,
                                            ),
                                            child: Txt(
                                              "~수업 예상 출제 문제 10문제 내줘",
                                              size:
                                                  constraints.maxWidth * 0.038,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Align(
                                            alignment: Alignment.centerLeft,
                                            child: Container(
                                              decoration: BoxDecoration(
                                                color: Colors.grey[600],
                                                borderRadius:
                                                    BorderRadius.circular(15),
                                              ),
                                              margin: EdgeInsets.symmetric(
                                                horizontal:
                                                    constraints.maxWidth * 0.02,
                                              ),
                                              padding: EdgeInsets.symmetric(
                                                vertical: 10,
                                                horizontal: 15,
                                              ),
                                              child: Txt(
                                                "~ 수업에 대한 예상 출제 문제 10개를 내드리겠습니다.\n1. ~~~ \n...\n10. ~~~\n답안도 원하면 드릴 수 있습니다.",
                                                color: Colors.white,
                                                size:
                                                    constraints.maxWidth *
                                                    0.038,
                                              ),
                                            ),
                                          ),
                                          Container(
                                            margin: EdgeInsets.only(
                                              left: constraints.maxWidth * 0.02,
                                              top: constraints.maxWidth * 0.02,
                                            ),
                                            width: constraints.maxWidth * 0.75,
                                            child: SingleChildScrollView(
                                              scrollDirection: Axis.horizontal,
                                              child: Row(
                                                spacing:
                                                    constraints.maxWidth * 0.02,
                                                children:
                                                    [
                                                          "..주차 필기",
                                                          "..주차 회의록",
                                                          "2025.2주차 수업 필기",
                                                          "..정리 내용 개념 정리",
                                                        ]
                                                        .map(
                                                          (memo) => Container(
                                                            padding: EdgeInsets.symmetric(
                                                              vertical:
                                                                  constraints
                                                                      .maxHeight *
                                                                  0.005,
                                                              horizontal:
                                                                  constraints
                                                                      .maxWidth *
                                                                  0.03,
                                                            ),
                                                            decoration:
                                                                BoxDecoration(
                                                                  color: Colors
                                                                      .grey,
                                                                  borderRadius:
                                                                      BorderRadius.circular(
                                                                        6,
                                                                      ),
                                                                ),
                                                            child: Txt(
                                                              memo,
                                                              size:
                                                                  constraints
                                                                      .maxWidth *
                                                                  0.03,
                                                              color:
                                                                  Colors.white,
                                                            ),
                                                          ),
                                                        )
                                                        .toList(),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 45),
                                    ],
                                  ),
                                ),
                                Align(
                                  alignment: Alignment.bottomCenter,
                                  child: Container(
                                    height: constraints.maxHeight * 0.07,
                                    width: double.infinity,
                                    padding: EdgeInsets.symmetric(
                                      vertical: constraints.maxHeight * 0.02,
                                      horizontal: constraints.maxWidth * 0.04,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.grey[400],
                                    ),
                                    child: Row(
                                      spacing: constraints.maxWidth * 0.03,
                                      children: [
                                        Expanded(
                                          child: Container(
                                            height: 50,
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                            ),
                                            child: TextField(
                                              cursorColor: Colors.grey,
                                              cursorHeight: 15,
                                              style: TextStyle(
                                                fontFamily: "memo",
                                                fontSize: 13,
                                                color: Colors.black,
                                                fontWeight: FontWeight.bold,
                                              ),
                                              decoration: InputDecoration(
                                                border: InputBorder.none,
                                                contentPadding: EdgeInsets.only(
                                                  bottom: 16,
                                                  left: 10,
                                                ),
                                                hintText: 'Enter text here',
                                                hintStyle: TextStyle(
                                                  fontFamily: "memo",
                                                  fontSize: 13,
                                                  color: Colors.grey,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                        Icon(Icons.send),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Align(
                        alignment: Alignment.topCenter,
                        child: Image.asset(
                          "assets/3d-robot.png",
                          width: constraints.maxWidth * 0.4,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

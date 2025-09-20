import 'package:flutter/material.dart';
import 'package:mobile_notes/screen_designs/memo_page/ai_icon.dart';
import 'package:mobile_notes/screen_designs/memo_page/camera_icon.dart';
import 'package:mobile_notes/screen_designs/memo_page/img_icon.dart';
import 'package:mobile_notes/screen_designs/memo_page/pencil_icon.dart';
import 'package:mobile_notes/screen_designs/memo_page/txt_icon.dart';
import 'package:mobile_notes/widgets/txt.dart';

class MemoPageDesign extends StatefulWidget {
  final PageController headController;
  const MemoPageDesign(this.headController, {super.key});

  @override
  State<MemoPageDesign> createState() => _MemoPageDesignState();
}

class _MemoPageDesignState extends State<MemoPageDesign> {
  late TextEditingController titleController;

  @override
  void initState() {
    super.initState();
    titleController = TextEditingController(text: "작성한 노트의 제목");
  }

  @override
  void dispose() {
    titleController.dispose();
    super.dispose();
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
                  alignment: Alignment.topCenter,
                  child: Padding(
                    padding: const EdgeInsets.all(5),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(5),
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
                        Expanded(
                          child: EditableText(
                            controller: titleController,
                            focusNode: FocusNode(),
                            style: TextStyle(
                              fontFamily: "memo",
                              color: Colors.black,
                              fontSize: constraints.maxWidth * 0.05,
                            ),
                            textAlign: TextAlign.center,
                            cursorColor: Colors.black,
                            backgroundCursorColor: Colors.black,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(5),
                          child: IconButton(
                            onPressed: () {},
                            icon: Icon(
                              Icons.save_alt,
                              size: constraints.maxWidth * 0.06,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  top: constraints.maxHeight * 0.1,
                  left: constraints.maxWidth * 0.1,
                  child: Image.asset(
                    "assets/hand-memo.png",
                    width: constraints.maxWidth * 0.8,
                  ),
                ),
                Positioned(
                  top: constraints.maxHeight * 0.4,
                  left: constraints.maxWidth * 0.1,
                  child: Image.asset(
                    "assets/ai-image.png",
                    width: constraints.maxWidth * 0.6,
                  ),
                ),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Container(
                    height: 100,
                    decoration: BoxDecoration(color: Colors.redAccent),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Align(
                          alignment: Alignment.topCenter,
                          child: Container(
                            height: 30,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.vertical(
                                bottom: Radius.circular(15),
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.1),
                                  blurRadius: 5,
                                  offset: Offset(0, 10),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Expanded(
                          child: Row(
                            spacing: constraints.maxWidth * 0.05,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children:
                                [
                                      AiIcon(constraints),
                                      ImgIcon(constraints),
                                      TxtIcon(constraints),
                                      PencilIcon(constraints),
                                      CameraIcon(constraints),
                                    ]
                                    .map((icon) => GestureDetector(child: icon))
                                    .toList(),
                          ),
                        ),
                      ],
                    ),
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

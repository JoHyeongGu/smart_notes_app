import 'package:flutter/material.dart';
import 'package:mobile_notes/screen_designs/main_page/calender_items.dart';
import 'package:mobile_notes/screen_designs/main_page/calender_selector.dart';
import 'package:mobile_notes/screen_designs/main_page/data.dart';
import 'package:mobile_notes/screen_designs/main_page/edit_class.dart';
import 'package:mobile_notes/screen_designs/main_page/notes_bar.dart';
import 'package:mobile_notes/screen_designs/main_page/task_note.dart';
import 'package:mobile_notes/screen_designs/main_page/time_calender.dart';
import 'package:mobile_notes/widgets/txt.dart';

class MainPageDesign extends StatefulWidget {
  final PageController headController;
  const MainPageDesign(this.headController, {super.key});

  @override
  State<MainPageDesign> createState() => _MainPageDesignState();
}

class _MainPageDesignState extends State<MainPageDesign> {
  ScrollController taskNoteController = ScrollController();
  late String calenderName;
  bool canTouchTaskNote = false;
  String dialog = "";
  String mainContent = "calender";
  ClassEle? editableClassData;
  ClassEle? noteCategory;

  @override
  void initState() {
    super.initState();
    calenderName = calenderDatas.keys.first;
  }

  @override
  void dispose() {
    taskNoteController.dispose();
    super.dispose();
  }

  void closeDialog() {
    setState(() {
      dialog = "";
    });
  }

  void selectNoteCategory(ClassEle select) {
    setState(() {
      mainContent = select.name;
      noteCategory = select;
    });
  }

  void turnOnClassEditor(ClassEle? data) {
    setState(() {
      editableClassData = data;
      dialog = "classEdit";
    });
  }

  void turnOnSelectCalender() {
    if (mainContent != "calender") {
      setState(() {
        mainContent = "calender";
      });
    } else {
      setState(() {
        dialog = "calender";
      });
    }
  }

  void selectCalender(String name) async {
    setState(() {
      mainContent = "calender";
      calenderName = name;
      dialog = "";
    });
  }

  void updateTaskNotePos(double offset) {
    if (offset - 100 <= -taskNoteController.position.viewportDimension) return;
    taskNoteController.jumpTo(-offset + 100);
  }

  void autoScrollTaskNote(double offset, bool closeBottom) {
    double nowScroll = taskNoteController.offset;
    double maxScroll = taskNoteController.position.viewportDimension;
    double halfScroll = maxScroll / (closeBottom ? 8 : 12);
    if (!closeBottom) halfScroll = maxScroll - halfScroll;
    if (nowScroll >= halfScroll) {
      taskNoteController.animateTo(
        maxScroll,
        duration: Duration(milliseconds: 700),
        curve: Curves.easeInOutCirc,
      );
      setState(() {
        canTouchTaskNote = true;
      });
    } else {
      taskNoteController.animateTo(
        0,
        duration: Duration(milliseconds: 700),
        curve: Curves.easeInOutCirc,
      );
      setState(() {
        canTouchTaskNote = false;
      });
    }
  }

  void changeMainContent(String change) {
    setState(() {
      mainContent = change;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top: 30),
      color: Colors.white,
      child: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          return Stack(
            children: [
              Column(
                children: [
                  Stack(
                    children: [
                      Center(
                        child: Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Image.asset(
                            "assets/freenote_logo.png",
                            height: 35,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 5),
                  Align(
                    alignment: Alignment.centerRight,
                    child: CalenderSelector(
                      constraints,
                      turnOnSelectCalender,
                      name: calenderName,
                      gotoNote: changeMainContent,
                    ),
                  ),
                  SizedBox(height: 15),
                  Expanded(
                    child: Stack(
                      children: [
                        mainContent == "calender"
                            ? TimeCalender(
                                data: calenderDatas[calenderName] ?? [],
                                calenderName: calenderName,
                                onDoubleClickClass: turnOnClassEditor,
                                selectNoteCate: selectNoteCategory,
                              )
                            : mainContent == "notes"
                            ? Padding(
                                padding: EdgeInsets.all(10).copyWith(top: 0),
                                child: SingleChildScrollView(
                                  child: Column(
                                    spacing: 15,
                                    children: [
                                      ...List.generate(calenderDatas[calenderName]!.length, (
                                        classIndex,
                                      ) {
                                        ClassEle data =
                                            calenderDatas[calenderName]![classIndex];
                                        return Column(
                                          spacing: 5,
                                          children: [
                                            Row(
                                              spacing: 10,
                                              children: [
                                                Flexible(
                                                  child: Container(
                                                    height: 1,
                                                    width: double.infinity,
                                                    color: data.color,
                                                  ),
                                                ),
                                                Txt(data.name),
                                                Flexible(
                                                  child: Container(
                                                    height: 1,
                                                    width: double.infinity,
                                                    color: data.color,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Stack(
                                              children: [
                                                Container(
                                                  width: constraints.maxWidth,
                                                  height: 170,
                                                  decoration: BoxDecoration(
                                                    color: data.color
                                                        .withValues(alpha: 0.6),
                                                  ),
                                                ),
                                                SingleChildScrollView(
                                                  scrollDirection:
                                                      Axis.horizontal,
                                                  child: Padding(
                                                    padding:
                                                        const EdgeInsets.symmetric(
                                                          horizontal: 10,
                                                        ),
                                                    child: Row(
                                                      spacing: 10,
                                                      children: List.filled(
                                                        7,
                                                        GestureDetector(
                                                          onTap: () {
                                                            widget
                                                                .headController
                                                                .animateToPage(
                                                                  2,
                                                                  duration:
                                                                      Duration(
                                                                        seconds:
                                                                            1,
                                                                      ),
                                                                  curve: Curves
                                                                      .easeInOutCirc,
                                                                );
                                                          },
                                                          child: Container(
                                                            width: 100,
                                                            height: 160,
                                                            margin:
                                                                EdgeInsets.symmetric(
                                                                  vertical: 5,
                                                                  horizontal: 1,
                                                                ),
                                                            padding:
                                                                EdgeInsets.all(
                                                                  5,
                                                                ),
                                                            decoration:
                                                                BoxDecoration(
                                                                  color: Colors
                                                                      .white,
                                                                  boxShadow: [
                                                                    BoxShadow(
                                                                      color: Colors
                                                                          .black,
                                                                      blurRadius:
                                                                          3,
                                                                    ),
                                                                  ],
                                                                ),
                                                            child: Center(
                                                              child: Txt(
                                                                "${data.name}에 대한 메모 제목",
                                                                maxLine: 4,
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        );
                                      }),
                                      SizedBox(
                                        height: constraints.maxWidth * 0.17,
                                      ),
                                    ],
                                  ),
                                ),
                              )
                            : noteCategory != null &&
                                  mainContent == noteCategory!.name
                            ? Column(
                                children: [
                                  Row(
                                    spacing: 10,
                                    children: [
                                      Flexible(
                                        child: Container(
                                          height: 1,
                                          width: double.infinity,
                                          color: noteCategory!.color,
                                        ),
                                      ),
                                      Txt(noteCategory!.name),
                                      Flexible(
                                        child: Container(
                                          height: 1,
                                          width: double.infinity,
                                          color: noteCategory!.color,
                                        ),
                                      ),
                                    ],
                                  ),
                                  if (mainContent != "모바일 UI/UX 프로젝트")
                                    Padding(
                                      padding: EdgeInsets.symmetric(
                                        vertical: constraints.maxHeight * 0.03,
                                      ),
                                      child: Txt(
                                        "작성된 메모가 없습니다.",
                                        color: Colors.grey,
                                      ),
                                    )
                                  else
                                    Expanded(
                                      child: SingleChildScrollView(
                                        child: SingleChildScrollView(
                                          scrollDirection: Axis.horizontal,
                                          child: Column(
                                            children: List.filled(
                                              5,
                                              Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 7,
                                                    ),
                                                child: Row(
                                                  spacing: 7,
                                                  children: List.filled(
                                                    4,
                                                    GestureDetector(
                                                      onTap: () {
                                                        widget.headController
                                                            .animateToPage(
                                                              2,
                                                              duration:
                                                                  Duration(
                                                                    seconds: 1,
                                                                  ),
                                                              curve: Curves
                                                                  .easeInOutCirc,
                                                            );
                                                      },
                                                      child: Container(
                                                        width:
                                                            constraints
                                                                .maxWidth *
                                                            0.25,
                                                        height:
                                                            constraints
                                                                .maxHeight *
                                                            0.2,
                                                        margin:
                                                            EdgeInsets.symmetric(
                                                              vertical: 5,
                                                              horizontal: 1,
                                                            ),
                                                        padding: EdgeInsets.all(
                                                          5,
                                                        ),
                                                        decoration:
                                                            BoxDecoration(
                                                              color:
                                                                  Colors.white,
                                                              boxShadow: [
                                                                BoxShadow(
                                                                  color: Colors
                                                                      .black,
                                                                  blurRadius: 3,
                                                                ),
                                                              ],
                                                            ),
                                                        child: Center(
                                                          child: Txt(
                                                            "모바일 UI/UX 프로젝트에 관한 메모",
                                                            maxLine: 4,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                ],
                              )
                            : Expanded(
                                child: Container(color: Colors.blueGrey),
                              ),
                        Align(
                          alignment: Alignment.bottomRight,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  widget.headController.animateToPage(
                                    1,
                                    duration: Duration(seconds: 1),
                                    curve: Curves.easeInOutCirc,
                                  );
                                },
                                child: Container(
                                  width: constraints.maxWidth * 0.17,
                                  height: constraints.maxWidth * 0.17,
                                  margin: EdgeInsets.all(10).copyWith(right: 0),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(10),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black,
                                        blurRadius: 3,
                                      ),
                                    ],
                                  ),
                                  child: Opacity(
                                    opacity: 0.6,
                                    child: Image.asset("assets/robot.png"),
                                  ),
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  widget.headController.animateToPage(
                                    2,
                                    duration: Duration(seconds: 1),
                                    curve: Curves.easeInOutCirc,
                                  );
                                },
                                child: Container(
                                  width: constraints.maxWidth * 0.17,
                                  height: constraints.maxWidth * 0.17,
                                  margin: EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(10),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black,
                                        blurRadius: 3,
                                      ),
                                    ],
                                  ),
                                  child: Icon(
                                    Icons.note_add_outlined,
                                    size: constraints.maxWidth * 0.12,
                                    color: Colors.grey,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  NotesBar(constraints, updateTaskNotePos, autoScrollTaskNote),
                ],
              ),
              IgnorePointer(
                ignoring: !canTouchTaskNote,
                child: TaskNote(
                  calenderName,
                  widget.headController,
                  constraints,
                  controller: taskNoteController,
                  updateTaskNotePos: updateTaskNotePos,
                  autoScrollTaskNote: autoScrollTaskNote,
                ),
              ),
              IgnorePointer(
                ignoring: dialog == "",
                child: GestureDetector(
                  onTap: () => closeDialog(),
                  child: AnimatedContainer(
                    duration: Duration(milliseconds: 100),
                    width: constraints.maxWidth,
                    height: constraints.maxHeight,
                    color: dialog != ""
                        ? Colors.black.withValues(alpha: 0.5)
                        : Colors.transparent,
                  ),
                ),
              ),
              if (dialog == "calender")
                CalenderItems(constraints, selectCalender),
              if (dialog == "classEdit")
                EditClass(
                  constraints,
                  data: editableClassData,
                  close: closeDialog,
                  calenderName: calenderName,
                ),
            ],
          );
        },
      ),
    );
  }
}

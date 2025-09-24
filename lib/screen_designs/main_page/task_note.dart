import 'package:flutter/material.dart';
import 'package:mobile_notes/screen_designs/main_page/data.dart';
import 'package:mobile_notes/widgets/txt.dart';

class TaskNote extends StatefulWidget {
  final String calenderName;
  final PageController headController;
  final ScrollController controller;
  final BoxConstraints constraints;
  final Function(double) updateTaskNotePos;
  final Function(double, bool) autoScrollTaskNote;
  final Function close;
  const TaskNote(
    this.calenderName,
    this.headController,
    this.constraints, {
    super.key,
    required this.controller,
    required this.updateTaskNotePos,
    required this.autoScrollTaskNote,
    required this.close,
  });

  @override
  State<TaskNote> createState() => _TaskNoteState();
}

class _TaskNoteState extends State<TaskNote> {
  bool onNewTask = false;
  late TextEditingController newTaskController;
  String taskCate = "전체";

  @override
  void initState() {
    super.initState();
    newTaskController = TextEditingController(text: "새로운 업무");
  }

  @override
  void dispose() {
    newTaskController.dispose();
    super.dispose();
  }

  Widget scrollSensor() {
    return SizedBox(
      width: widget.constraints.maxWidth,
      height: widget.constraints.maxHeight / 10,
      child: GestureDetector(
        onVerticalDragUpdate: (details) {
          widget.updateTaskNotePos(
            details.localPosition.dy -
                widget.controller.position.viewportDimension,
          );
        },
        onVerticalDragEnd: (details) {
          widget.autoScrollTaskNote(details.localPosition.dy, false);
        },
      ),
    );
  }

  Widget content() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Txt("업무 표지", color: Colors.white, size: 20),
          Container(
            height: 5,
            margin: EdgeInsets.symmetric(horizontal: 15, vertical: 5),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Color(0xff4e100c), width: 0.2),
            ),
            padding: EdgeInsets.only(
              right:
                  widget.constraints.maxWidth *
                  (taskData.where((t) => !t.completed).length /
                      taskData.length),
            ),
            child: Container(color: Colors.redAccent),
          ),
          SizedBox(height: widget.constraints.maxHeight * 0.015),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children:
                  [
                        ClassEle(
                          name: "전체",
                          week: WeekType.monday,
                          start: 0,
                          end: 0,
                          color: Colors.red,
                        ),
                        ...calenderDatas[widget.calenderName]!,
                      ]
                      .map(
                        (c) => GestureDetector(
                          onTap: () {
                            setState(() {
                              taskCate = c.name;
                            });
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              vertical: widget.constraints.maxHeight * 0.01,
                              horizontal: widget.constraints.maxHeight * 0.015,
                            ),
                            margin: EdgeInsets.symmetric(
                              vertical: widget.constraints.maxHeight * 0.01,
                              horizontal: widget.constraints.maxWidth * 0.013,
                            ),
                            decoration: BoxDecoration(
                              color: c.color,
                              borderRadius: BorderRadius.circular(15),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.3),
                                  blurRadius: 3,
                                ),
                              ],
                            ),
                            child: Txt(
                              c.name,
                              color: Colors.white,
                              size: widget.constraints.maxHeight * 0.015,
                            ),
                          ),
                        ),
                      )
                      .toList(),
            ),
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: widget.constraints.maxWidth * 0.05,
              ),
              child: Txt(
                taskCate,
                color: Colors.white,
                size: widget.constraints.maxHeight * 0.025,
              ),
            ),
          ),
          Expanded(
            child: Container(
              width: double.infinity,
              margin: EdgeInsets.symmetric(
                vertical: widget.constraints.maxHeight * 0.01,
                horizontal: widget.constraints.maxWidth * 0.05,
              ),
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.2),
                    blurRadius: 10,
                  ),
                ],
              ),
              padding: EdgeInsets.all(10),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (onNewTask)
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: widget.constraints.maxWidth * 0.03,
                          vertical: widget.constraints.maxHeight * 0.01,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.3),
                          borderRadius: BorderRadius.circular(5),
                          border: Border(
                            bottom: BorderSide(
                              color: Colors.black.withValues(alpha: 0.3),
                              width: 1,
                            ),
                          ),
                        ),
                        child: Row(
                          spacing: 10,
                          children: [
                            Flexible(
                              child: EditableText(
                                controller: newTaskController,
                                focusNode: FocusNode(),
                                style: TextStyle(
                                  fontFamily: "memo",
                                  fontSize: widget.constraints.maxWidth * 0.042,
                                ),
                                cursorColor: Colors.white,
                                backgroundCursorColor: Colors.black.withValues(
                                  alpha: 0.3,
                                ),
                                onChanged: (_) {},
                              ),
                            ),
                            IconButton(
                              icon: Icon(Icons.add, color: Colors.white),
                              iconSize: widget.constraints.maxHeight * 0.03,
                              onPressed: () => setState(() {
                                onNewTask = false;
                                taskData.insert(
                                  0,
                                  TaskType(
                                    content: newTaskController.text,
                                    className: taskCate,
                                  ),
                                );
                                newTaskController.text =
                                    "새로운 업무 ${taskData.length}";
                              }),
                            ),
                          ],
                        ),
                      ),
                    ...taskData
                        .where(
                          (task) =>
                              taskCate == "전체" || task.className == taskCate,
                        )
                        .map(
                          (task) => Container(
                            padding: EdgeInsets.symmetric(
                              vertical: widget.constraints.maxHeight * 0.01,
                            ),
                            width: double.infinity,
                            decoration: BoxDecoration(
                              border: Border(
                                bottom: BorderSide(
                                  color: Colors.black.withValues(alpha: 0.3),
                                  width: 1,
                                ),
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Flexible(
                                  child: SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Txt(
                                      task.content,
                                      color: Colors.white,
                                      isCancel: task.completed,
                                      size: widget.constraints.maxWidth * 0.042,
                                    ),
                                  ),
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    if (task.completed)
                                      GestureDetector(
                                        onTap: () => setState(() {
                                          taskData.remove(task);
                                        }),
                                        child: Icon(
                                          Icons.delete_forever_outlined,
                                          color: Colors.white.withValues(
                                            alpha: 0.7,
                                          ),
                                          size:
                                              widget.constraints.maxHeight *
                                              0.03,
                                        ),
                                      ),
                                    Checkbox(
                                      side: BorderSide(
                                        color: Colors.black.withValues(
                                          alpha: 0.7,
                                        ),
                                      ),
                                      value: task.completed,
                                      onChanged: (check) async {
                                        setState(() {
                                          task.completed = check!;
                                        });
                                        await Future.delayed(
                                          Duration(milliseconds: 400),
                                        );
                                        if (check!) {
                                          setState(() {
                                            taskData.remove(task);
                                            taskData.add(task);
                                          });
                                        }
                                      },
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              vertical: widget.constraints.maxHeight * 0.02,
            ),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: Size(
                  widget.constraints.maxWidth * 0.5,
                  widget.constraints.maxHeight * 0.06,
                ),
              ),
              onPressed: () => setState(() {
                onNewTask = true;
              }),
              child: Icon(
                Icons.note_add_outlined,
                size: widget.constraints.maxHeight * 0.04,
              ),
            ),
          ),
          SizedBox(height: widget.constraints.maxHeight * 0.05),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.constraints.maxWidth,
      height: widget.constraints.maxHeight,
      child: SingleChildScrollView(
        controller: widget.controller,
        physics: NeverScrollableScrollPhysics(),
        child: Column(
          children: [
            SizedBox(
              width: widget.constraints.maxWidth,
              height: widget.constraints.maxHeight,
            ),
            GestureDetector(
              onTap: () => widget.close(),
              child: Container(
                color: Colors.transparent,
                width: widget.constraints.maxWidth,
                height: 45,
              ),
            ),
            Container(
              width: widget.constraints.maxWidth,
              height: widget.constraints.maxHeight,
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.vertical(top: Radius.circular(15)),
                boxShadow: [
                  BoxShadow(
                    color: Color(0xff71241f).withValues(alpha: 0.3),
                    blurRadius: 3,
                    offset: Offset(0, -1),
                  ),
                ],
              ),
              child: Stack(children: [content(), scrollSensor()]),
            ),
          ],
        ),
      ),
    );
  }
}

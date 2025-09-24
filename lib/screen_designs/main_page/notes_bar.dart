import 'package:flutter/material.dart';
import 'package:mobile_notes/screen_designs/main_page/data.dart';
import 'package:mobile_notes/screen_designs/main_page/task_title.dart';

class NotesBar extends StatefulWidget {
  final BoxConstraints constraints;
  final Function(double, bool) autoScroll;
  final Function(double) UpdateFunction;
  const NotesBar(
    this.constraints,
    this.UpdateFunction,
    this.autoScroll, {
    super.key,
  });

  @override
  State<NotesBar> createState() => _NotesBarState();
}

class _NotesBarState extends State<NotesBar> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        GestureDetector(
          onVerticalDragUpdate: (details) {
            widget.UpdateFunction(details.localPosition.dy);
          },
          onVerticalDragEnd: (details) {
            widget.autoScroll(details.localPosition.dy, true);
          },
          child: Padding(
            padding: EdgeInsets.only(top: 7),
            child: Column(
              children: [
                Container(height: 3, color: Colors.red),
                Container(height: 7, color: Colors.grey[200]),
                Container(
                  height: widget.constraints.maxHeight * 0.1,
                  width: double.infinity,
                  color: Colors.red,
                  padding: const EdgeInsets.symmetric(
                    vertical: 15,
                    horizontal: 20,
                  ),
                  child: Center(
                    child: SingleChildScrollView(
                      child: Column(
                        spacing: 5,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          LayoutBuilder(
                            builder: (context, constraint) {
                              return Container(
                                height: 5,
                                width: constraint.maxWidth,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: Color(0xff4e100c),
                                    width: 0.2,
                                  ),
                                ),
                                padding: EdgeInsets.only(
                                  right:
                                      constraint.maxWidth *
                                      (taskData
                                              .where((t) => !t.completed)
                                              .length /
                                          taskData.length),
                                ),
                                child: Container(color: Colors.redAccent),
                              );
                            },
                          ),
                          Row(
                            spacing: 8,
                            children: [
                              if (taskData
                                  .where((task) => !task.completed)
                                  .isNotEmpty)
                                Container(
                                  width: widget.constraints.maxHeight * 0.005,
                                  height: widget.constraints.maxHeight * 0.005,
                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(alpha: 0.8),
                                    borderRadius: BorderRadius.circular(100),
                                  ),
                                ),
                              TaskTitle(widget.constraints),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.filled(
            10,
            Container(
              width: 7,
              height: 30,
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: Color(0xff871e15).withValues(alpha: 0.3),
                    blurRadius: 1,
                    spreadRadius: 1.2,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

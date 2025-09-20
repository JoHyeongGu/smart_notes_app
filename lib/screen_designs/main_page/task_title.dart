import 'dart:async';

import 'package:flutter/material.dart';
import 'package:mobile_notes/screen_designs/main_page/data.dart';
import 'package:mobile_notes/widgets/txt.dart';

class TaskTitle extends StatefulWidget {
  final BoxConstraints constraints;
  const TaskTitle(this.constraints, {super.key});

  @override
  State<TaskTitle> createState() => _TaskTitleState();
}

class _TaskTitleState extends State<TaskTitle> {
  late Timer _timer;
  PageController verticalController = PageController();
  ScrollController horizontalController = ScrollController();

  void update() async {
    if (!horizontalController.hasClients || !verticalController.hasClients) {
      return;
    }
    horizontalController.animateTo(
      horizontalController.position.viewportDimension,
      duration: Duration(seconds: 3),
      curve: Curves.linear,
    );
    await Future.delayed(Duration(seconds: 3));
    if (!horizontalController.hasClients || !verticalController.hasClients) {
      return;
    }
    if (verticalController.page! >= taskData.length - 1) {
      verticalController.animateToPage(
        0,
        duration: Duration(milliseconds: 500),
        curve: Curves.linear,
      );
    } else {
      verticalController.nextPage(
        duration: Duration(milliseconds: 500),
        curve: Curves.linear,
      );
    }
  }

  void firstUpdate() async {
    await Future.delayed(Duration(seconds: 3));
    update();
  }

  @override
  void initState() {
    super.initState();
    firstUpdate();
    _timer = Timer.periodic(const Duration(seconds: 6), (timer) {
      update();
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    verticalController.dispose();
    horizontalController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Flexible(
      child: SizedBox(
        height: widget.constraints.maxHeight * 0.02,
        child: PageView(
          controller: verticalController,
          physics: NeverScrollableScrollPhysics(),
          scrollDirection: Axis.vertical,
          children: taskData
              .where((task) => !task.completed)
              .map(
                (task) => SingleChildScrollView(
                  controller: horizontalController,
                  physics: NeverScrollableScrollPhysics(),
                  scrollDirection: Axis.horizontal,
                  child: Txt(
                    task.content,
                    size: widget.constraints.maxHeight * 0.017,
                    color: Colors.white.withValues(alpha: 0.9),
                    maxLine: 1,
                  ),
                ),
              )
              .toList(),
        ),
      ),
    );
  }
}

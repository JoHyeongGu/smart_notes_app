import 'dart:async';
import 'package:flutter/material.dart';
import 'package:mobile_notes/screen_designs/main_page/data.dart';
import 'package:mobile_notes/widgets/txt.dart';

class TimeCalender extends StatefulWidget {
  final CalenderItem data;
  final String calenderName;
  final Function(ClassEle) selectNoteCate;
  final Function(ClassEle?) onDoubleClickClass;
  const TimeCalender({
    super.key,
    required this.data,
    required this.calenderName,
    required this.selectNoteCate,
    required this.onDoubleClickClass,
  });

  @override
  State<TimeCalender> createState() => _TimeCalenderState();
}

class _TimeCalenderState extends State<TimeCalender> {
  late List<WeekType> weekList;
  int maxEnd = 15;
  DateTime now = DateTime.now();

  Offset touchPos = Offset.zero;
  int hoveredIndex = 0;
  WeekType hoveredColumn = WeekType.monday;

  @override
  void initState() {
    super.initState();
    weekList = getWeekList(widget.calenderName);
  }

  void updateTouchPos(Offset pos) {
    setState(() {
      touchPos = pos;
    });
  }

  void updateHoveredInfo(int index, WeekType column) {
    if (index == hoveredIndex && column == hoveredColumn) return;
    hoveredIndex = index;
    hoveredColumn = column;
  }

  void updateCalender(WeekType week, ClassEle target) {
    setState(() {
      touchPos = Offset.zero;
      Iterable<ClassEle> filteredData = widget.data.where(
        (c) =>
            c.name != target.name &&
            c.week == hoveredColumn &&
            c.start <= hoveredIndex &&
            c.end >= hoveredIndex,
      );
      if (filteredData.isNotEmpty) return;
      int end = hoveredIndex + (target.end - target.start);
      filteredData = widget.data.where(
        (c) =>
            c.name != target.name &&
            c.week == hoveredColumn &&
            c.start >= hoveredIndex &&
            c.start <= end,
      );
      if (filteredData.isNotEmpty) end = filteredData.first.start - 1;
      if (end >= maxEnd) end = maxEnd;
      target.week = hoveredColumn;
      target.start = hoveredIndex;
      target.end = end;
    });
  }

  // For UserFlow
  void gotoTomorrow() {
    setState(() {
      now = now.add(Duration(days: 1));
    });
  }

  Widget weekBlock(WeekType week) {
    return Flexible(
      child: Stack(
        children: [
          if (now.weekday - 1 == week.index)
            LayoutBuilder(
              builder: (BuildContext context, BoxConstraints constraints) {
                return SunIcon(gotoTomorrow, length: constraints.maxWidth);
              },
            ),
          Container(
            decoration: BoxDecoration(
              color: now.weekday - 1 == week.index
                  ? Color(0xffffb23d)
                  : Colors.grey,
              borderRadius: BorderRadius.circular(5),
            ),
            width: double.infinity,
            padding: EdgeInsets.symmetric(vertical: 2),
            child: Center(
              child: Txt(parsingWeekEle(week), size: 15, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  Row sortWidgets(List<Widget> children) {
    return Row(
      spacing: 1,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: children,
    );
  }

  String parsingWeekEle(WeekType week) {
    switch (week) {
      case WeekType.monday:
        return "월";
      case WeekType.tuesday:
        return "화";
      case WeekType.wednesday:
        return "수";
      case WeekType.thursday:
        return "목";
      case WeekType.friday:
        return "금";
      case WeekType.saturday:
        return "토";
      case WeekType.sunday:
        return "일";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Column(
            spacing: 2,
            children: [
              Row(children: weekList.map((week) => weekBlock(week)).toList()),
              SizedBox(
                height: constraints.maxHeight - 50,
                child: SingleChildScrollView(
                  child: SizedBox(
                    height: maxEnd * constraints.maxHeight * 0.085,
                    child: Stack(
                      children: [
                        SizedBox(
                          height: maxEnd * constraints.maxHeight * 0.08,
                          child: Row(
                            spacing: 1,
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: weekList
                                .map(
                                  (week) => Flexible(
                                    child: Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(5),
                                        border: BoxBorder.all(
                                          color: Colors.grey.withValues(
                                            alpha: 0.3,
                                          ),
                                          width: 1,
                                        ),
                                      ),
                                      child: Column(
                                        children: List.generate(
                                          maxEnd,
                                          (index) => ClassEmpty(
                                            index: index,
                                            column: week,
                                            size: constraints.maxHeight * 0.08,
                                            touchPos: touchPos,
                                            updateHoveredInfo:
                                                updateHoveredInfo,
                                            createClassBlock:
                                                widget.onDoubleClickClass,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                )
                                .toList(),
                          ),
                        ),
                        ...widget.data.map(
                          (c) => Positioned(
                            top: (c.start - 1) * constraints.maxHeight * 0.08,
                            left:
                                c.week.index *
                                constraints.maxWidth /
                                weekList.length,
                            child: ClassBlock(
                              c,
                              updateTouchPos,
                              updateCalender,
                              width: constraints.maxWidth / weekList.length,
                              calenderName: widget.calenderName,
                              calenderWeek: c.week,
                              blockSize: constraints.maxHeight * 0.08,
                              onDoubleClick: widget.onDoubleClickClass,
                              selectNoteCate: widget.selectNoteCate,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class SunIcon extends StatefulWidget {
  final double length;
  final Function gotoTomorrow;
  const SunIcon(this.gotoTomorrow, {super.key, required this.length});

  @override
  State<SunIcon> createState() => _SunIconState();
}

class _SunIconState extends State<SunIcon> {
  late Timer _timer;
  late double xPos;
  late bool isNight;

  @override
  void initState() {
    super.initState();
    updateXPos();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        updateXPos();
        // For UserFlow
        DateTime now = DateTime.now();
        if (now.second < 1) widget.gotoTomorrow();
      });
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  void updateXPos() {
    xPos = (widget.length - 20) * (DateTime.now().second / 60);
    isNight = DateTime.now().second >= 60 * 0.74;
  }

  @override
  Widget build(BuildContext context) {
    return Transform.translate(
      offset: Offset(xPos, -22),
      child: Icon(
        isNight ? Icons.nightlight : Icons.sunny,
        size: isNight ? 18 : 20,
        color: Color(0xffffb23d),
      ),
    );
  }
}

class ClassBlock extends StatefulWidget {
  final ClassEle data;
  final double width;
  final double blockSize;
  final String calenderName;
  final WeekType calenderWeek;
  final Function(WeekType, ClassEle) updateCalender;
  final Function(Offset) updateTouchPos;
  final Function(ClassEle) onDoubleClick;
  final Function(ClassEle) selectNoteCate;
  const ClassBlock(
    this.data,
    this.updateTouchPos,
    this.updateCalender, {
    super.key,
    required this.width,
    this.blockSize = 30,
    required this.calenderName,
    required this.calenderWeek,
    required this.onDoubleClick,
    required this.selectNoteCate,
  });

  @override
  State<ClassBlock> createState() => _ClassBlockState();
}

class _ClassBlockState extends State<ClassBlock> {
  late double position;
  late int blockLength;
  final Color borderColor = Colors.black.withValues(alpha: 0.1);

  bool isSelected = false;

  @override
  void initState() {
    super.initState();
    blockLength = widget.data.end - widget.data.start + 1;
    position = widget.blockSize * (widget.data.start - 1);
  }

  @override
  void didUpdateWidget(covariant ClassBlock oldWidget) {
    super.didUpdateWidget(oldWidget);
    setState(() {
      blockLength = widget.data.end - widget.data.start + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        widget.selectNoteCate(widget.data);
      },
      onDoubleTap: () {
        widget.onDoubleClick(widget.data);
      },
      onLongPress: () {
        setState(() {
          isSelected = true;
        });
      },
      onLongPressEnd: (details) {
        setState(() {
          isSelected = false;
        });
        widget.updateCalender(widget.calenderWeek, widget.data);
      },
      onLongPressMoveUpdate: (details) {
        widget.updateTouchPos(details.globalPosition);
      },
      child: Container(
        width: widget.width,
        height: widget.blockSize * blockLength,
        decoration: BoxDecoration(
          color: widget.data.color,
          borderRadius: BorderRadius.circular(5),
          border: BoxBorder.all(color: borderColor, width: 2),
        ),
        padding: EdgeInsets.all(2),
        child: Stack(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.filled(
                blockLength - 1,
                Container(height: 2, color: borderColor),
              ),
            ),
            Container(
              color: isSelected
                  ? Colors.black.withValues(alpha: 0.2)
                  : Colors.transparent,
            ),
            Txt(
              (widget.data.start + 8).toString(),
              color: Colors.black.withValues(alpha: 0.4),
              size: widget.blockSize * 0.22,
            ),
            Column(
              spacing: widget.blockSize * 0.1,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Txt(
                  widget.data.name,
                  color: Colors.white,
                  size: widget.blockSize * 0.26,
                  align: TextAlign.center,
                  maxLine: blockLength,
                ),
                if (widget.data.desc != "")
                  Flexible(
                    child: Txt(
                      widget.data.desc,
                      color: Colors.white,
                      size: widget.blockSize * 0.23,
                      align: TextAlign.center,
                      maxLine: 1,
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class ClassEmpty extends StatefulWidget {
  final int index;
  final WeekType column;
  final double size;
  final Offset touchPos;
  final Function(int, WeekType) updateHoveredInfo;
  final Function(ClassEle?) createClassBlock;
  const ClassEmpty({
    super.key,
    required this.index,
    required this.column,
    required this.size,
    required this.touchPos,
    required this.updateHoveredInfo,
    required this.createClassBlock,
  });

  @override
  State<ClassEmpty> createState() => _ClassEmptyState();
}

class _ClassEmptyState extends State<ClassEmpty> {
  GlobalKey key = GlobalKey();
  bool isHovered = false;

  @override
  void didUpdateWidget(covariant ClassEmpty oldWidget) {
    super.didUpdateWidget(oldWidget);
    final RenderBox? renderBox =
        key.currentContext?.findRenderObject() as RenderBox?;
    if (renderBox == null) return;
    Offset renderPos = renderBox.localToGlobal(Offset.zero);
    Size renderSize = renderBox.size;
    Rect renderArea = renderPos & renderSize;
    setState(() {
      isHovered = renderArea.contains(widget.touchPos);
    });
    if (isHovered) {
      widget.updateHoveredInfo(widget.index + 1, widget.column);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Flexible(
      child: GestureDetector(
        onTap: () {
          widget.createClassBlock(
            ClassEle(
              name: "새로운 일정",
              week: widget.column,
              start: widget.index + 1,
              end: widget.index + 1,
            ),
          );
        },
        child: Container(
          key: key,
          width: double.infinity,
          height: widget.size,
          decoration: BoxDecoration(
            color: isHovered ? Colors.grey[300] : Colors.white,
            border: Border(
              bottom: BorderSide(
                color: Colors.grey.withValues(alpha: 0.3),
                width: 1,
              ),
            ),
          ),
          child: widget.column == WeekType.monday
              ? Txt(
                  (widget.index + 9).toString(),
                  size: widget.size * 0.22,
                  color: Colors.grey.withValues(alpha: 0.5),
                )
              : null,
        ),
      ),
    );
  }
}

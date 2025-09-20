import 'package:flutter/material.dart';
import 'package:mobile_notes/screen_designs/main_page/data.dart';
import 'package:mobile_notes/widgets/txt.dart';

class EditClass extends StatefulWidget {
  final BoxConstraints constraints;
  final ClassEle? data;
  final String calenderName;
  final Function close;
  const EditClass(
    this.constraints, {
    super.key,
    this.data,
    required this.calenderName,
    required this.close,
  });

  @override
  State<EditClass> createState() => _EditClassState();
}

class _EditClassState extends State<EditClass> {
  late TextEditingController nameController;
  late TextEditingController descController;
  late PageController weekController;
  late PageController startController;
  late PageController endController;
  late ClassEle data;
  String title = "일정 블록 생성";

  void save() {
    if (widget.data != null &&
        calenderDatas[widget.calenderName]!.contains(widget.data)) {
      widget.data!.copyFrom(data);
    } else {
      calenderDatas[widget.calenderName]!.add(data);
    }
    widget.close();
  }

  void delete() {
    calenderDatas[widget.calenderName]!.removeWhere((c) => c.compare(data));
    widget.close();
  }

  @override
  void initState() {
    super.initState();
    if (widget.data != null) {
      data = widget.data!.copyWith();
      title = "일정 블록 편집";
    } else {
      data = ClassEle(name: "일정 이름", week: WeekType.monday, start: 1, end: 1);
    }
    nameController = TextEditingController(text: data.name);
    descController = TextEditingController(text: data.desc);
    weekController = PageController(initialPage: data.week.index);
    startController = PageController(initialPage: data.start - 1);
    endController = PageController(initialPage: data.end - data.start);
    weekController.addListener(() {
      data.week = WeekType.values[weekController.page!.toInt()];
    });
    startController.addListener(() {
      data.start = startController.page!.toInt() + 1;
    });
    endController.addListener(() {
      data.end = endController.page!.toInt() + data.start;
    });
  }

  @override
  void dispose() {
    nameController.dispose();
    descController.dispose();
    weekController.dispose();
    startController.dispose();
    endController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: data.color,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            width: 3,
            color: Colors.black.withValues(alpha: 0.3),
          ),
        ),
        padding: const EdgeInsets.all(15),
        margin: const EdgeInsets.all(15),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _topMenu(),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  spacing: 5,
                  children:
                      [
                            Colors.red,
                            Colors.redAccent,
                            Colors.deepOrange,
                            Colors.orange,
                            Colors.amber,
                            Colors.lightGreen,
                            Colors.cyan,
                            Colors.indigoAccent,
                            Colors.indigo,
                            Colors.blueGrey,
                            Colors.deepPurple,
                            Colors.deepPurpleAccent,
                            Colors.purple,
                          ]
                          .map(
                            (c) => GestureDetector(
                              onTap: () => setState(() {
                                data.color = c;
                              }),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: c,
                                  borderRadius: BorderRadius.circular(100),
                                  border: Border.all(
                                    color: Colors.black.withValues(alpha: 0.2),
                                  ),
                                ),
                                width: 20,
                                height: 20,
                              ),
                            ),
                          )
                          .toList(),
                ),
              ),
            ),
            // SizedBox(height: widget.constraints.maxHeight * 0.04),
            _editRow(
              field: "이름",
              controller: nameController,
              onChanged: (change) {
                data.name = change;
              },
            ),
            _editRow(
              field: "강의실(부제목)",
              controller: descController,
              onChanged: (change) {
                data.desc = change;
              },
            ),
            Row(
              children: [
                _selectRow(
                  field: "요일 ",
                  items: ["월", "화", "수", "목", "금", "토", "일"],
                  controller: weekController,
                  twoChar: false,
                ),
                _selectRow(
                  field: "시 ~ ",
                  items: List.generate(24 - 1, (hour) => (hour + 9).toString()),
                  controller: startController,
                ),
                _selectRow(
                  field: "시",
                  items: List.generate(
                    24 - (data.start + 8),
                    (hour) => (hour + data.start + 9).toString(),
                  ),
                  controller: endController,
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: save,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: data.color,
                    foregroundColor: Colors.white,
                    elevation: 3, // 그림자 높이
                  ),
                  child: Icon(
                    Icons.check,
                    size: widget.constraints.maxWidth * 0.05,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _editRow({
    required String field,
    required TextEditingController controller,
    required Function(String) onChanged,
  }) {
    return Row(
      spacing: 10,
      children: [
        Txt(
          field,
          color: Colors.black.withValues(alpha: 0.7),
          size: widget.constraints.maxWidth * 0.05,
        ),
        Flexible(
          child: EditableText(
            controller: controller,
            focusNode: FocusNode(),
            style: TextStyle(
              fontFamily: "memo",
              fontSize: widget.constraints.maxWidth * 0.05,
            ),
            cursorColor: Colors.black.withValues(alpha: 0.3),
            backgroundCursorColor: Colors.black.withValues(alpha: 0.3),
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }

  Widget _selectRow({
    required String field,
    required List<String> items,
    required PageController controller,
    bool twoChar = true,
  }) {
    return Row(
      spacing: 5,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        SizedBox(
          height: widget.constraints.maxWidth * 0.05 * 1.55,
          width: widget.constraints.maxWidth * 0.06,
          child: GestureDetector(
            onTap: () {
              if (controller.page == WeekType.sunday.index) {
                controller.animateToPage(
                  0,
                  duration: Duration(milliseconds: 300),
                  curve: Curves.easeInOutCirc,
                );
              } else {
                controller.nextPage(
                  duration: Duration(milliseconds: 300),
                  curve: Curves.easeInOutCirc,
                );
              }
            },
            child: PageView(
              controller: controller,
              scrollDirection: Axis.vertical,
              children: items
                  .map(
                    (w) => Txt(
                      w,
                      color: Colors.white,
                      size: widget.constraints.maxWidth * 0.05,
                      align: TextAlign.end,
                    ),
                  )
                  .toList(),
            ),
          ),
        ),
        Txt(
          field,
          size: widget.constraints.maxWidth * 0.05,
          color: Colors.black.withValues(alpha: 0.7),
        ),
      ],
    );
  }

  Widget _topMenu() {
    return Stack(
      children: [
        Align(
          alignment: Alignment.topLeft,
          child: GestureDetector(
            onTap: delete,
            child: Icon(
              Icons.delete_forever_outlined,
              color: Colors.black.withValues(alpha: 0.3),
              size: widget.constraints.maxWidth * 0.06,
            ),
          ),
        ),
        Align(
          alignment: Alignment.center,
          child: Txt(
            title,
            color: Colors.white,
            size: widget.constraints.maxWidth * 0.05,
          ),
        ),
        Align(
          alignment: Alignment.topRight,
          child: GestureDetector(
            onTap: () => widget.close(),
            child: Icon(
              Icons.close,
              color: Colors.black.withValues(alpha: 0.3),
              size: widget.constraints.maxWidth * 0.05,
            ),
          ),
        ),
      ],
    );
  }
}

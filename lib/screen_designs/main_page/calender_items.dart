import 'package:flutter/material.dart';
import 'package:mobile_notes/screen_designs/main_page/data.dart';
import 'package:mobile_notes/widgets/txt.dart';

class CalenderItems extends StatefulWidget {
  final BoxConstraints constraints;
  final Function(String) selectCalender;
  const CalenderItems(this.constraints, this.selectCalender, {super.key});

  @override
  State<CalenderItems> createState() => _CalenderItemsState();
}

class _CalenderItemsState extends State<CalenderItems> {
  bool isAddCal = false;
  TextEditingController? editingController;

  void initEditingController() {
    if (editingController != null) editingController!.dispose();
    setState(() {
      editingController = TextEditingController(
        text: "시간표${calenderDatas.keys.length + 1}",
      );
    });
  }

  @override
  void initState() {
    super.initState();
    initEditingController();
  }

  @override
  void dispose() {
    editingController!.dispose();
    super.dispose();
  }

  void addCalender() {
    setState(() {
      isAddCal = false;
      calenderDatas[editingController!.text] = [];
    });
    initEditingController();
  }

  Widget item(String name) {
    return ElevatedButton(
      onPressed: () => widget.selectCalender(name),
      style: ButtonStyle(),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 30),
        child: Row(
          spacing: 7,
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.calendar_month),
            Txt(name, size: 18, maxLine: 1),
          ],
        ),
      ),
    );
  }

  Widget newCalender() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 40),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: Colors.grey[400],
      ),
      child: Row(
        spacing: 7,
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.edit_calendar, color: Colors.black, size: 18),
          SizedBox(
            width: 15.0 * editingController!.text.length - 5,
            child: EditableText(
              controller: editingController!,
              autofocus: true,
              focusNode: FocusNode(),
              style: TextStyle(
                fontFamily: "memo",
                fontSize: 18,
                color: Colors.black,
              ),
              cursorColor: Colors.black,
              backgroundCursorColor: Colors.black,
              onSubmitted: (_) {
                addCalender();
              },
            ),
          ),
          GestureDetector(
            onTap: addCalender,
            child: Icon(Icons.check, color: Colors.black, size: 18),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        child: Column(
          spacing: 15,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ...calenderDatas.keys.map((c) => item(c)),
            if (isAddCal) newCalender(),
            IconButton(
              onPressed: () {
                setState(() {
                  isAddCal = true;
                });
              },
              icon: Icon(Icons.add, size: 50, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}

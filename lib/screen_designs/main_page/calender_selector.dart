import 'package:flutter/material.dart';
import 'package:mobile_notes/widgets/txt.dart';

class CalenderSelector extends StatefulWidget {
  final String name;
  final BoxConstraints constraints;
  final Function turnOnDialog;
  final Function(String) gotoNote;
  const CalenderSelector(
    this.constraints,
    this.turnOnDialog, {
    super.key,
    required this.name,
    required this.gotoNote,
  });

  @override
  State<CalenderSelector> createState() => _CalenderSelectorState();
}

class _CalenderSelectorState extends State<CalenderSelector> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Row(
            children: [
              MenuBtn(
                widget.constraints,
                onClick: () => widget.gotoNote("notes"),
                widthFit: 0.2,
                child: Txt("노트"),
              ),
              Spacer(),
              MenuBtn(
                widget.constraints,
                onClick: widget.turnOnDialog,
                child: Txt(widget.name),
              ),
            ],
          ),
        ),
        Container(
          decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.3)),
          width: double.infinity,
          height: 1,
        ),
      ],
    );
  }
}

class MenuBtn extends StatefulWidget {
  final Widget? child;
  final Function onClick;
  final BoxConstraints constraints;
  final double widthFit;
  const MenuBtn(
    this.constraints, {
    super.key,
    required this.onClick,
    this.child,
    this.widthFit = 0.3,
  });

  @override
  State<MenuBtn> createState() => _MenuBtnState();
}

class _MenuBtnState extends State<MenuBtn> {
  bool isClicked = false;

  @override
  Widget build(BuildContext context) {
    BorderSide line = BorderSide(
      color: Colors.black.withValues(alpha: 0.3),
      width: 1,
    );
    return GestureDetector(
      onTap: () => widget.onClick(),
      onTapDown: (details) {
        setState(() {
          isClicked = true;
        });
      },
      onTapUp: (details) {
        setState(() {
          isClicked = false;
        });
      },
      onTapCancel: () {
        setState(() {
          isClicked = false;
        });
      },
      child: Container(
        height: 25,
        width: widget.constraints.maxWidth * widget.widthFit,
        decoration: BoxDecoration(
          color: isClicked ? Colors.grey[300] : Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(10)),
          border: Border(top: line, right: line, left: line),
        ),
        child: Center(child: widget.child),
      ),
    );
  }
}

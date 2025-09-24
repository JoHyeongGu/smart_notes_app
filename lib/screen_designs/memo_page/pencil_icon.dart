import 'package:flutter/material.dart';

class PencilIcon extends StatefulWidget {
  final BoxConstraints constraints;
  final bool isClicked;
  const PencilIcon(this.constraints, {super.key, required this.isClicked});

  @override
  State<PencilIcon> createState() => _PencilIconState();
}

class _PencilIconState extends State<PencilIcon> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.constraints.maxWidth * 0.12,
      height: widget.constraints.maxWidth * 0.12,
      decoration: BoxDecoration(
        color: widget.isClicked ? Color(0xffaf3b3b) : Colors.redAccent,
        border: Border.all(
          color: Colors.black.withValues(alpha: 0.2),
          width: 1,
        ),
        boxShadow: widget.isClicked
            ? null
            : [BoxShadow(color: Colors.black, blurRadius: 3)],
        borderRadius: BorderRadius.circular(6),
      ),
      child: Center(
        child: Icon(
          Icons.draw_outlined,
          size: widget.constraints.maxWidth * 0.08,
          color: Colors.white,
        ),
      ),
    );
  }
}

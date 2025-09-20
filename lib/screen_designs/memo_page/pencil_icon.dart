import 'package:flutter/material.dart';

class PencilIcon extends StatefulWidget {
  final BoxConstraints constraints;
  const PencilIcon(this.constraints, {super.key});

  @override
  State<PencilIcon> createState() => _PencilIconState();
}

class _PencilIconState extends State<PencilIcon> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.constraints.maxWidth * 0.1,
      height: widget.constraints.maxWidth * 0.1,
      decoration: BoxDecoration(
        color: Color(0xffaf3b3b),
        border: Border.all(
          color: Colors.black.withValues(alpha: 0.2),
          width: 1,
        ),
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

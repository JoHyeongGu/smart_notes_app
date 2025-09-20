import 'package:flutter/material.dart';
import 'package:mobile_notes/widgets/txt.dart';

class TxtIcon extends StatefulWidget {
  final BoxConstraints constraints;
  const TxtIcon(this.constraints, {super.key});

  @override
  State<TxtIcon> createState() => _TxtIconState();
}

class _TxtIconState extends State<TxtIcon> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.constraints.maxWidth * 0.1,
      height: widget.constraints.maxWidth * 0.1,
      decoration: BoxDecoration(
        color: Colors.redAccent,
        border: Border.all(
          color: Colors.black.withValues(alpha: 0.1),
          width: 1,
        ),
        boxShadow: [BoxShadow(color: Colors.black, blurRadius: 3)],
        borderRadius: BorderRadius.circular(6),
      ),
      child: Align(
        alignment: Alignment.topCenter,
        child: Text(
          "T",
          style: TextStyle(
            color: Colors.white,
            fontSize: widget.constraints.maxWidth * 0.07,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

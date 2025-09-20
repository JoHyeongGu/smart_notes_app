import 'package:flutter/material.dart';
import 'package:mobile_notes/widgets/txt.dart';

class AiIcon extends StatefulWidget {
  final BoxConstraints constraints;
  const AiIcon(this.constraints, {super.key});

  @override
  State<AiIcon> createState() => _AiIconState();
}

class _AiIconState extends State<AiIcon> {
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
      child: Center(
        child: Txt(
          "AI",
          size: widget.constraints.maxWidth * 0.07,
          color: Colors.white,
        ),
      ),
    );
  }
}

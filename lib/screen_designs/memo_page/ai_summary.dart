import 'package:flutter/material.dart';
import 'package:mobile_notes/widgets/txt.dart';

class AiSummary extends StatefulWidget {
  final BoxConstraints constraints;
  final bool isClicked;
  final Function(bool?) switchSummary;
  const AiSummary(
    this.constraints, {
    super.key,
    required this.switchSummary,
    required this.isClicked,
  });

  @override
  State<AiSummary> createState() => _AiSummaryState();
}

class _AiSummaryState extends State<AiSummary> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        widget.switchSummary(null);
      },
      child: Container(
        width: widget.constraints.maxWidth * 0.12,
        height: widget.constraints.maxWidth * 0.12,
        decoration: BoxDecoration(
          color: widget.isClicked ? Color(0xffaf3b3b) : Colors.redAccent,
          border: Border.all(
            color: Colors.black.withValues(alpha: 0.1),
            width: 1,
          ),
          boxShadow: widget.isClicked
              ? null
              : [BoxShadow(color: Colors.black, blurRadius: 3)],
          borderRadius: BorderRadius.circular(6),
        ),
        child: Center(
          child: Icon(
            Icons.library_books,
            color: Colors.white,
            size: widget.constraints.maxWidth * 0.08,
          ),
        ),
      ),
    );
  }
}

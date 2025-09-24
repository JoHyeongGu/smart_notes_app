import 'package:flutter/material.dart';
import 'package:mobile_notes/widgets/txt.dart';

class AiImageIcon extends StatefulWidget {
  final BoxConstraints constraints;
  const AiImageIcon(this.constraints, {super.key});

  @override
  State<AiImageIcon> createState() => _AiImageIconState();
}

class _AiImageIconState extends State<AiImageIcon> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.constraints.maxWidth * 0.12,
      height: widget.constraints.maxWidth * 0.12,
      decoration: BoxDecoration(
        color: Colors.redAccent,
        border: Border.all(
          color: Colors.black.withValues(alpha: 0.1),
          width: 1,
        ),
        boxShadow: [BoxShadow(color: Colors.black, blurRadius: 3)],
        borderRadius: BorderRadius.circular(6),
      ),
      child: Stack(
        children: [
          Center(
            child: Icon(
              Icons.image,
              color: Colors.white,
              size: widget.constraints.maxWidth * 0.08,
            ),
          ),
          Positioned(
            top: 6,
            left: widget.constraints.maxWidth * 0.04,
            child: Text(
              "AI",
              style: TextStyle(
                fontSize: widget.constraints.maxWidth * 0.03,
                color: Colors.redAccent,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

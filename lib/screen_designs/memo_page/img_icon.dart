import 'package:flutter/material.dart';

class ImgIcon extends StatefulWidget {
  final BoxConstraints constraints;
  const ImgIcon(this.constraints, {super.key});

  @override
  State<ImgIcon> createState() => _ImgIconState();
}

class _ImgIconState extends State<ImgIcon> {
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
      child: Icon(
        Icons.image_outlined,
        color: Colors.white,
        size: widget.constraints.maxWidth * 0.08,
      ),
    );
  }
}

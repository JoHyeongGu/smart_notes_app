import 'package:flutter/material.dart';

class CameraIcon extends StatefulWidget {
  final BoxConstraints constraints;
  const CameraIcon(this.constraints, {super.key});

  @override
  State<CameraIcon> createState() => _CameraIconState();
}

class _CameraIconState extends State<CameraIcon> {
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
      child: Center(
        child: Icon(
          Icons.camera_alt_outlined,
          size: widget.constraints.maxWidth * 0.08,
          color: Colors.white,
        ),
      ),
    );
  }
}

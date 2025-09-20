import 'package:flutter/material.dart';

class Txt extends StatelessWidget {
  final String content;
  final double size;
  final Color color;
  final String font;
  final TextAlign align;
  final int maxLine;
  final bool isCancel;
  final EdgeInsetsGeometry? padding;
  const Txt(
    this.content, {
    super.key,
    this.size = 14,
    this.color = Colors.black,
    this.font = "memo",
    this.align = TextAlign.start,
    this.maxLine = 100,
    this.isCancel = false,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding ?? EdgeInsets.zero,
      child: Text(
        content,
        textAlign: align,
        overflow: TextOverflow.ellipsis,
        maxLines: maxLine,
        style: TextStyle(
          decoration: isCancel ? TextDecoration.lineThrough : null,
          decorationColor: color,
          decorationThickness: 3,
          fontSize: size,
          color: color,
          fontFamily: "memo",
        ),
      ),
    );
  }
}

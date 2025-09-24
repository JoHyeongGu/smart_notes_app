import 'package:flutter/material.dart';

class ZoomableImage extends StatefulWidget {
  final String path;
  final double width;
  final double height;
  final BorderRadiusGeometry? radius;
  const ZoomableImage(
    this.path, {
    super.key,
    this.width = 500,
    this.height = 250,
    this.radius,
  });

  @override
  State<ZoomableImage> createState() => _ZoomableImageState();
}

class _ZoomableImageState extends State<ZoomableImage> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() {
        isHovered = true;
      }),
      onExit: (_) => setState(() {
        isHovered = false;
      }),
      child: GestureDetector(
        onTap: () {
          showDialog(
            context: context,
            builder: (_) => Dialog(
              child: Image.asset(
                "assets/${widget.path}",
                fit: BoxFit.contain,
                width: double.infinity,
              ),
            ),
          );
        },
        child: AnimatedContainer(
          duration: Duration(milliseconds: 100),
          width: widget.width,
          height: widget.height,
          margin: EdgeInsets.all(10),
          decoration: BoxDecoration(
            borderRadius: widget.radius,
            boxShadow: [BoxShadow(color: Colors.black, blurRadius: 1)],
          ),
          child: Stack(
            children: [
              SizedBox(
                height: double.infinity,
                child: AnimatedOpacity(
                  duration: Duration(milliseconds: 100),
                  opacity: isHovered ? 0.6 : 1,
                  child: Image.asset("assets/${widget.path}", fit: BoxFit.fill),
                ),
              ),
              AnimatedOpacity(
                duration: Duration(milliseconds: 100),
                opacity: isHovered ? 0.7 : 0,
                child: Center(
                  child: Icon(
                    Icons.search_rounded,
                    color: Colors.white,
                    size: 40,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

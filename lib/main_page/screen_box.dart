import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:mobile_notes/widgets/txt.dart';

class ScreenBox extends StatefulWidget {
  final Widget? body;
  final bool turnOnAnimation;
  final List<Widget> description;
  const ScreenBox(
    this.body, {
    super.key,
    this.turnOnAnimation = true,
    required this.description,
  });

  @override
  State<ScreenBox> createState() => _ScreenBoxState();
}

class _ScreenBoxState extends State<ScreenBox> {
  bool turnOn = true;
  double topPadding = 30;

  @override
  void initState() {
    super.initState();
    if (widget.turnOnAnimation) {
      turnOnAnimate();
    }
  }

  void turnOnAnimate() async {
    setState(() {
      turnOn = false;
    });
    await Future.delayed(Duration(milliseconds: 600));
    setState(() {
      turnOn = true;
    });
  }

  Widget camera(double width) {
    double size = 20;
    return Positioned(
      top: size / 3,
      left: width / 2 - size / 2,
      child: Align(
        alignment: Alignment.center,
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.circular(100),
          ),
        ),
      ),
    );
  }

  Widget topBar() {
    String time = DateFormat("h:mm").format(DateTime.now());
    return Container(
      width: double.infinity,
      height: topPadding,
      color: Colors.black.withValues(alpha: 0.8),
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Txt(time, color: Colors.white, size: 15),
          Spacer(),
          Icon(Icons.wifi, color: Colors.white, size: 16),
          Icon(Icons.signal_cellular_alt, color: Colors.white, size: 16),
          Container(
            width: 30,
            height: 16,
            margin: EdgeInsets.only(left: 3),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Center(child: Txt("100", size: 12)),
          ),
        ],
      ),
    );
  }

  Widget homeBtn(double width) {
    return Positioned(
      bottom: 0,
      child: SizedBox(
        width: width,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 130,
              height: 5,
              margin: EdgeInsets.only(bottom: 3),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(30),
              ),
            ),
          ],
        ),
      ),
    );
  }

  final Widget blackScreen = IgnorePointer(
    ignoring: true,
    child: Container(color: Colors.black),
  );

  @override
  Widget build(BuildContext context) {
    double ratio = 720 / 1544;
    double height = MediaQuery.of(context).size.height * 0.85;
    double width = height * ratio;
    return Container(
      height: height,
      width: width * 1.8,
      padding: EdgeInsets.symmetric(
        horizontal: MediaQuery.of(context).size.width * 0.1,
      ),
      child: Row(
        spacing: MediaQuery.of(context).size.width * 0.05,
        children: [
          Container(
            width: width,
            height: height,
            padding: EdgeInsets.all(5),
            decoration: BoxDecoration(
              color: Colors.grey[800],
              borderRadius: BorderRadius.circular(30),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(25),
              child: Stack(
                children: [
                  SizedBox(
                    width: double.infinity,
                    height: double.infinity,
                    child: widget.body ?? blackScreen,
                  ),
                  topBar(),
                  camera(width),
                  homeBtn(width),
                  AnimatedOpacity(
                    duration: Duration(milliseconds: 300),
                    opacity: turnOn ? 0 : 1,
                    child: blackScreen,
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: widget.description,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

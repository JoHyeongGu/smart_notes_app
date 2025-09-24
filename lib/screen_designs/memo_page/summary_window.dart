import 'package:flutter/material.dart';
import 'package:mobile_notes/widgets/txt.dart';

class SummaryWindow extends StatefulWidget {
  final BoxConstraints constraints;
  final bool windowOn;
  String visibleTitle = "";
  String visibleKeywords = "";
  String visibleContent = "";
  SummaryWindow(this.constraints, {super.key, this.windowOn = false});

  @override
  State<SummaryWindow> createState() => _SummaryWindowState();
}

class _SummaryWindowState extends State<SummaryWindow> {
  String title = "주제: AI를 활용한 메모";
  String keywords = "핵심 키워드: '메모 (Memo)', '인공\n지능 (AI)', '기록 보조', '디지털 도우미'";
  String content = """ AI를 활용한 메모 작성을 주제로 하고 있다.
수기 메모와 함께 AI가 기록을 보조하는 개념을 표현했다.
로봇 이미지를 통해 학습과 정리를 돕는 AI의 역할을\n시각화했다.
  """;
  bool loading = true;

  @override
  void didUpdateWidget(covariant SummaryWindow oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.visibleTitle.isEmpty && widget.windowOn)
      turnOn();
    else if (widget.visibleTitle.isNotEmpty && !widget.windowOn) {
      widget.visibleTitle = "";
      widget.visibleKeywords = "";
      widget.visibleContent = "";
    }
  }

  void turnOn() async {
    if (loading) await Future.delayed(Duration(seconds: 1));
    setState(() {
      loading = false;
    });
    if (widget.visibleTitle.isNotEmpty) return;
    for (int rune in title.runes) {
      await Future.delayed(Duration(milliseconds: 10));
      setState(() {
        widget.visibleTitle += String.fromCharCode(rune);
      });
    }
    await Future.delayed(Duration(milliseconds: 30));
    for (int rune in keywords.runes) {
      await Future.delayed(Duration(milliseconds: 10));
      setState(() {
        widget.visibleKeywords += String.fromCharCode(rune);
      });
    }
    await Future.delayed(Duration(milliseconds: 30));
    for (int rune in content.runes) {
      await Future.delayed(Duration(milliseconds: 10));
      setState(() {
        widget.visibleContent += String.fromCharCode(rune);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 300,
      width: widget.constraints.maxWidth,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(15)),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.4), blurRadius: 5),
        ],
      ),
      child: Stack(
        children: [
          if (loading)
            Center(
              child: Transform.translate(
                offset: Offset(0, -30),
                child: CircularProgressIndicator(),
              ),
            ),
          Positioned(
            top: 5,
            child: Opacity(
              opacity: 0.4,
              child: Image.asset("assets/robot.png"),
            ),
          ),
          Positioned(
            top: 30,
            left: 100,
            child: Txt(widget.visibleTitle, size: 20),
          ),
          Positioned(
            top: 60,
            left: 100,
            child: Txt(widget.visibleKeywords, size: 12),
          ),
          Positioned(top: 110, left: 10, child: Txt(widget.visibleContent)),
        ],
      ),
    );
  }
}

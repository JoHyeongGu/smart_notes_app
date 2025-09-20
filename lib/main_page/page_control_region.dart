import 'package:flutter/material.dart';

class PageControlRegion extends StatefulWidget {
  final int count;
  final PageController controller;
  const PageControlRegion({
    super.key,
    this.count = 1,
    required this.controller,
  });

  @override
  State<PageControlRegion> createState() => _PageControlRegionState();
}

class _PageControlRegionState extends State<PageControlRegion> {
  bool isOn = true;
  bool allocateCurrent = true;
  final double gap = 15;
  final double buttonSize = 15;

  int current = 0;

  void pageToIndex(int index) async {
    setState(() {
      current = index;
      allocateCurrent = false;
    });
    widget.controller.animateToPage(
      index,
      duration: Duration(milliseconds: 500),
      curve: Curves.easeOutCirc,
    );
    await Future.delayed(Duration(milliseconds: 500));
    setState(() {
      allocateCurrent = true;
    });
  }

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(() {
      if (allocateCurrent) {
        setState(() {
          current = widget.controller.page!.toInt();
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    double rowLength = widget.count * buttonSize + gap * (widget.count - 1);
    return AnimatedContainer(
      curve: Curves.easeInOutQuad,
      duration: Duration(milliseconds: 300),
      height: 60,
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          end: Alignment.topCenter,
          begin: Alignment.bottomCenter,
          colors: [
            isOn ? Colors.black.withValues(alpha: 0.5) : Colors.transparent,
            Colors.transparent,
          ],
        ),
      ),
      child: MouseRegion(
        onEnter: (details) => setState(() {
          isOn = true;
        }),
        onExit: (details) => setState(() {
          isOn = false;
        }),
        child: Stack(
          children: [
            AnimatedPositioned(
              duration: Duration(milliseconds: 100),
              bottom: isOn ? buttonSize : -buttonSize,
              left: MediaQuery.of(context).size.width / 2 - rowLength / 2,
              child: Row(
                spacing: gap,
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  widget.count,
                  (index) => PageButton(
                    index,
                    current: current,
                    buttonSize: buttonSize,
                    controller: widget.controller,
                    onClicked: pageToIndex,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PageButton extends StatefulWidget {
  final PageController controller;
  final int index;
  final int current;
  final double buttonSize;
  final Function(int) onClicked;
  const PageButton(
    this.index, {
    super.key,
    this.buttonSize = 10,
    required this.current,
    required this.controller,
    required this.onClicked,
  });

  @override
  State<PageButton> createState() => _PageButtonState();
}

class _PageButtonState extends State<PageButton> {
  bool isFocused = false;
  bool isClicked = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (details) => setState(() {
        isFocused = true;
      }),
      onExit: (details) => setState(() {
        isFocused = false;
      }),
      child: GestureDetector(
        onTap: () => widget.onClicked(widget.index),
        onTapDown: (details) => setState(() {
          isClicked = true;
        }),
        onTapUp: (details) => setState(() {
          isClicked = false;
        }),
        onTapCancel: () => setState(() {
          isClicked = false;
        }),
        child: AnimatedContainer(
          duration: Duration(milliseconds: 100),
          width: isFocused ? widget.buttonSize * 1.2 : widget.buttonSize,
          height: isFocused ? widget.buttonSize * 1.2 : widget.buttonSize,
          decoration: BoxDecoration(
            color: widget.index == widget.current
                //widget.index == widget.controller.page?.toInt()
                ? Colors.white
                : isClicked
                ? Colors.grey[800]
                : Colors.grey[600],
            borderRadius: BorderRadius.circular(100),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

class DoubleTapDemo extends StatefulWidget {
  const DoubleTapDemo({super.key});

  @override
  State<DoubleTapDemo> createState() => _DoubleTapDemoState();
}

class _DoubleTapDemoState extends State<DoubleTapDemo> {
  Color boxColor = Colors.blue;

  void changeColor() {
    setState(() {
      boxColor = boxColor == Colors.blue ? Colors.red : Colors.blue;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Double Tap Demo-6451071049")),
      body: Center(
        child: GestureDetector(
          onDoubleTap: changeColor,
          child: Container(width: 150, height: 150, color: boxColor),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

class PointerDemo extends StatefulWidget {
  const PointerDemo({super.key});

  @override
  State<PointerDemo> createState() => _PointerDemoState();
}

class _PointerDemoState extends State<PointerDemo> {
  String position = "Touch anywhere";

  void updatePosition(PointerEvent event) {
    setState(() {
      position = "X: ${event.position.dx}, Y: ${event.position.dy}";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Pointer Event Demo-6451071049")),
      body: Listener(
        onPointerDown: updatePosition,
        child: Container(
          width: double.infinity,
          height: double.infinity,
          color: Colors.grey[300],
          child: Center(
            child: Text(position, style: const TextStyle(fontSize: 20)),
          ),
        ),
      ),
    );
  }
}

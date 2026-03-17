import 'package:flutter/material.dart';

class LongPressDemo extends StatelessWidget {
  const LongPressDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Long Press Demo-6451071049")),
      body: Center(
        child: GestureDetector(
          onLongPress: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("Long press detected - MSSV: 6451071049"),
              ),
            );
          },
          child: const Card(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Text("Press and hold me"),
            ),
          ),
        ),
      ),
    );
  }
}

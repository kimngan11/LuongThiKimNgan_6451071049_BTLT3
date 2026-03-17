import 'package:flutter/material.dart';

import 'views/bai1_tap.dart';
import 'views/bai2_doubleTap.dart';
import 'views/bai3.LongPress.dart';
import 'views/bai4_tapCounter.dart';
import 'views/bai5_pointerEvent.dart';

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  void openPage(BuildContext context, Widget page) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => page));
  }

  Widget menuButton(BuildContext context, String title, Widget page) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: ElevatedButton(
        onPressed: () => openPage(context, page),
        child: Text(title),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("BTLT3 Menu - MSSV 6451071049")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            menuButton(context, "Bài 1 - Tap Demo", const TapDemo()),
            menuButton(context, "Bài 2 - Double Tap", const DoubleTapDemo()),
            menuButton(context, "Bài 3 - Long Press", const LongPressDemo()),
            menuButton(context, "Bài 4 - Tap Counter", const TapCounter()),
            menuButton(context, "Bài 5 - Pointer Event", const PointerDemo()),
          ],
        ),
      ),
    );
  }
}

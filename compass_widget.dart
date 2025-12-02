import 'package:flutter/material.dart';
import 'dart:math';

class CompassWidget extends StatelessWidget {
  final double heading;

  const CompassWidget({super.key, required this.heading});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Transform.rotate(
        angle: (heading * (pi / 180) * -1),
        child: Image.asset(
          "assets/compass.png", // kamu bisa ganti sesuai gambar
          width: 180,
        ),
      ),
    );
  }
}

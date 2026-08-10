import 'package:flutter/material.dart';

Color?
color;

class BackgroundAppColor {
  final hour = DateTime.now().hour;

  Color getBackgroundColor() {
    if (hour >=
            6 &&
        hour <=
            12) {
      return color = const Color.fromARGB(
        255,
        149,
        184,
        245,
      );
    }

    if (hour >=
            13 &&
        hour <=
            17) {
      return color = const Color.fromARGB(
        255,
        247,
        198,
        124,
      );
    } else {
      return color = const Color.fromARGB(
        255,
        54,
        70,
        157,
      );
    }
  }
}

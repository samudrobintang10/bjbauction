import 'package:flutter/material.dart';

class CustomColors {
  static const primary = Color(0xff1B517E);
  static const primaryDark = Color(0xff0F3556);
  static const secondary = Color(0xffB8D6F9);
  static const tertiary = Color(0xffEDC817);
  static const background = Color(0xffF4F7FB);
  static const textMuted = Color(0xff6B7A8C);

  static const headerGradient = LinearGradient(
    colors: [primaryDark, primary],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static List<BoxShadow> softShadow = [
    BoxShadow(
      color: primary.withOpacity(0.10),
      blurRadius: 20,
      offset: const Offset(0, 8),
    ),
  ];
}

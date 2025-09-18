import 'package:flutter/material.dart';

class AppColors {
  static const yelloBtnColor = Color(0xffFFD204);
  static const whitBtnColor = Color(0xffFEE0B9);
  static const peachBtnColor = Color(0xffFEE0B9);
  static const blackTxtColor = Color(0xff112238);
  static const txtFieldBorderColor = Color(0xff9CA9CC);
  static const signupTxtColor = Color(0xffD63F99);
  static const arrowBackColor = Color(0xff686868);

  static const Color gradientStart = Color(0xFF94A4CF);
  static const Color gradientMiddle = Color(0xFFC8D0E4);
  static const Color gradientEnd = Color(0xFF73C7F6);

  final LinearGradient myGradient = const LinearGradient(
    colors: [gradientStart, gradientMiddle, gradientEnd],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}

import 'package:flutter/material.dart';

abstract class ColorsManager {
  static const Color textHint = Color(0xFF9CA3AF);
}

void main() {
  const style = TextStyle(color: ColorsManager.textHint);
  print(style);
}

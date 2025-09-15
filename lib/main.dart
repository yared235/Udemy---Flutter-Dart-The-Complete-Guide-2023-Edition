import 'package:flutter/material.dart';
import 'styled_text.dart';

void main() {
  runApp(
    const MaterialApp(
      home: Scaffold(
        body: Center(
          child: StyledText("Roll Dice App"),
        ),
      ),
    ),
  );
}

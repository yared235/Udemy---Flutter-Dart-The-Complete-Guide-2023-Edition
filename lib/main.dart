import 'package:flutter/material.dart';
import 'styled_text.dart';

void main() {
  runApp(
    const MaterialApp(
      home: Scaffold(
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            StyledText("Welcome to Dice Roller"),
            Text("Tap the button to roll")
          ],
        ),
      ),
    ),
  );
}

import 'package:flutter/material.dart';
import 'roll_dice.dart';

void main() {
  runApp(
    const MaterialApp(
      home: Scaffold(
        body: Center(
          child: DiceRoller(),
        ),
      ),
    ),
  );
}

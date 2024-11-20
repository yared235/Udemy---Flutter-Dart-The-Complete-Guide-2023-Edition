#!/bin/bash
# -----------------------------------
# Roll Dice App - Commit Replay Script
# Based on Udemy Flutter & Dart: The Complete Guide [2025 Edition]
# Section 2: Flutter & Dart Basics (Roll Dice App)
# -----------------------------------

# init git
git init
git checkout -b main

# create base files
cat > README.md <<'EOF'
# Roll Dice App 🎲

Built while following **Udemy – Flutter & Dart: The Complete Guide [2025 Edition]**
Section 2: Flutter & Dart Basics - Getting a Solid Foundation (Roll Dice App)

This repo shows a step-by-step commit history to reflect the learning journey.
EOF

cat > .gitignore <<'EOF'
# Flutter / Dart
.dart_tool/
.packages
build/
.idea/
.vscode/
pubspec.lock
EOF

# -------------------------------
# Commit 1: Run app & functions
# -------------------------------
mkdir -p lib

cat > lib/main.dart <<'EOF'
import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(
      home: Scaffold(
        body: Center(
          child: Text("Hello Flutter!"),
        ),
      ),
    ),
  );
}
EOF

git add .
GIT_AUTHOR_DATE="2024-11-20T09:00:00" GIT_COMMITTER_DATE="2024-11-20T09:00:00" \
git commit -m "feat: initialize project & learned running app & basic Dart functions"

# -------------------------------
# Commit 2: Import packages, widget basics, passing data
# -------------------------------
cat > lib/styled_text.dart <<'EOF'
import 'package:flutter/material.dart';

class StyledText extends StatelessWidget {
  const StyledText(this.text, {super.key});
  final String text;

  @override
  Widget build(context) {
    return Text(
      text,
      style: const TextStyle(fontSize: 40, color: Colors.deepOrange),
    );
  }
}
EOF

cat > lib/main.dart <<'EOF'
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
EOF

git add .
GIT_AUTHOR_DATE="2024-11-20T12:00:00" GIT_COMMITTER_DATE="2024-11-20T12:00:00" \
git commit -m "feat: import packages, add StyledText widget, pass values"

# -------------------------------
# Commit 3: Combine widgets & build widget tree
# -------------------------------
cat > lib/main.dart <<'EOF'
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
EOF

git add .
GIT_AUTHOR_DATE="2024-11-20T16:00:00" GIT_COMMITTER_DATE="2024-11-20T16:00:00" \
git commit -m "feat: combine multiple widgets and build widget tree with const"

# -------------------------------
# Commit 4: DiceRoller logic (state, random numbers)
# -------------------------------
cat > lib/roll_dice.dart <<'EOF'
import 'dart:math';
import 'package:flutter/material.dart';
import 'styled_text.dart';

final randomizer = Random();

class DiceRoller extends StatefulWidget {
  const DiceRoller({super.key});
  @override
  State<DiceRoller> createState() => _DiceRollerState();
}

class _DiceRollerState extends State<DiceRoller> {
  var current = 1;

  void rollDice() {
    setState(() {
      current = randomizer.nextInt(6) + 1;
    });
  }

  @override
  Widget build(context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text("Dice: $current", style: const TextStyle(fontSize: 32)),
        TextButton(
          onPressed: rollDice,
          child: const StyledText("Roll Dice"),
        ),
      ],
    );
  }
}
EOF

cat > lib/main.dart <<'EOF'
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
EOF

git add .
GIT_AUTHOR_DATE="2024-11-21T09:30:00" GIT_COMMITTER_DATE="2024-11-21T09:30:00" \
git commit -m "feat: add DiceRoller with stateful widget and random number logic"

# -------------------------------
# Commit 5: Add dice images & show image instead of text
# -------------------------------
mkdir -p assets/images
# ⚠️ copy dice-1.png … dice-6.png into assets/images/ manually

cat >> pubspec.yaml <<'EOF'

flutter:
  assets:
    - assets/images/dice-1.png
    - assets/images/dice-2.png
    - assets/images/dice-3.png
    - assets/images/dice-4.png
    - assets/images/dice-5.png
    - assets/images/dice-6.png
EOF

cat > lib/roll_dice.dart <<'EOF'
import 'dart:math';
import 'package:flutter/material.dart';
import 'styled_text.dart';

final randomizer = Random();

class DiceRoller extends StatefulWidget {
  const DiceRoller({super.key});
  @override
  State<DiceRoller> createState() => _DiceRollerState();
}

class _DiceRollerState extends State<DiceRoller> {
  var activeDiceImage = 2;

  void rollDice() {
    setState(() {
      activeDiceImage = randomizer.nextInt(6) + 1;
    });
  }

  @override
  Widget build(context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
          'assets/images/dice-$activeDiceImage.png',
          width: 200,
        ),
        TextButton(
          onPressed: rollDice,
          child: const StyledText("Roll Dice"),
        ),
      ],
    );
  }
}
EOF

git add .
GIT_AUTHOR_DATE="2024-11-21T13:00:00" GIT_COMMITTER_DATE="2024-11-21T13:00:00" \
git commit -m "feat: add dice images, update DiceRoller to show images instead of text"

# -------------------------------
# Commit 6: Gradient container, polish, refactor
# -------------------------------
cat > lib/flutter_container.dart <<'EOF'
import 'package:flutter/material.dart';
import 'roll_dice.dart';

Alignment startAlignment = Alignment.topLeft;
var stopAlignment = Alignment.bottomRight;

class GradiantContainer extends StatelessWidget {
  const GradiantContainer(this.colors1, {super.key});
  final colors1;
  @override
  Widget build(context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: colors1,
          begin: startAlignment,
          end: stopAlignment,
        ),
      ),
      child: const Center(
        child: DiceRoller(),
      ),
    );
  }
}
EOF

cat > lib/main.dart <<'EOF'
import 'package:flutter/material.dart';
import 'flutter_container.dart';

void main() {
  runApp(
    const MaterialApp(
      home: Scaffold(
        body: GradiantContainer([Colors.deepPurple, Color.fromARGB(255, 77, 255, 107)]),
      ),
    ),
  );
}
EOF

git add .
GIT_AUTHOR_DATE="2024-11-21T18:00:00" GIT_COMMITTER_DATE="2024-11-21T18:00:00" \
git commit -m "chore: add gradient background container, refactor code structure, polish UI"

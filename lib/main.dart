import 'dart:math'; // Imported to use the Random() function

import 'package:flutter/material.dart';

void main() {
  runApp(const DiceApp());
}

class DiceApp extends StatelessWidget {
  const DiceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Hides the "Debug" banner in the top right corner
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        // Using the specific navy blue color you provided
        backgroundColor: const Color(0xFF002455),
        appBar: AppBar(
          title: const Text("Dicee", style: TextStyle(color: Colors.white)),
          centerTitle: true,
          backgroundColor: const Color(0xFF002455),
          elevation: 0, // Removes shadow for a flat look
        ),
        // Center ensures the dice row is vertically in the middle of the screen
        body: const Center(child: DiceGame()),
      ),
    );
  }
}

class DiceGame extends StatefulWidget {
  const DiceGame({super.key});

  @override
  State<DiceGame> createState() => _DiceGameState();
}

class _DiceGameState extends State<DiceGame> {
  // State variables to hold the current dice numbers (start with 1)
  int leftDiceNumber = 1;
  int rightDiceNumber = 1;

  // Logic to randomize the dice
  void rollDice() {
    // setState triggers a rebuild of the widget.
    // Without this, the variables would change, but the screen wouldn't update.
    setState(() {
      // Random().nextInt(6) gives 0-5. We add 1 to get 1-6.
      leftDiceNumber = Random().nextInt(6) + 1;
      rightDiceNumber = Random().nextInt(6) + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // EXPANDED 1: Left Die
        // Expanded ensures the image fills the available horizontal space
        Expanded(
          child: TextButton(
            onPressed: () {
              rollDice();
            },
            // Padding added so the dice don't touch the screen edges or each other
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Image.asset('images/dice$leftDiceNumber.png'),
            ),
          ),
        ),

        // EXPANDED 2: Right Die
        Expanded(
          child: TextButton(
            onPressed: () {
              rollDice();
            },
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              // String interpolation: injects the variable into the string
              child: Image.asset('images/dice$rightDiceNumber.png'),
            ),
          ),
        ),
      ],
    );
  }
}

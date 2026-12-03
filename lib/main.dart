import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: DiceGameScreen());
  }
}

class DiceGameScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<DiceGameScreen> createState() => _DiceGameScreenState();
}

class _DiceGameScreenState extends State<DiceGameScreen> {
  String score = "0";
  String totalTurns = "10";
  int firstDiceNumber = 1;
  int secondDiceNumber = 1;
  int result = 0;
  int turnsLeft = 0;
  int finalScore = 0;
  bool isWin = false;

  int randomDice() {
    final random = Random();
    int randomDiceNumber = random.nextInt(6) + 1;
    return randomDiceNumber;
  }

  void checkResult() {
    setState(() {
      if (totalTurns == "0") {
        finalScore = int.parse(score);

        if (finalScore >= 10) {
          isWin = true;
        } else {
          isWin = false;
        }
      }
    });
  }

  void rollTheDice() {
    if (int.parse(totalTurns) <= 0) {
      checkResult();
      return;
    }

    setState(() {
      firstDiceNumber = randomDice();
      secondDiceNumber = randomDice();
      turnsLeft = int.parse(totalTurns) - 1;
      totalTurns = turnsLeft.toString();
      if (firstDiceNumber == 6 && secondDiceNumber == 6) {
        result = int.parse(score) + 10;
        score = result.toString();
        return;
      } else if (firstDiceNumber == 1 && secondDiceNumber == 1) {
        result = int.parse(score) + 10;
        score = result.toString();
        return;
      } else if (firstDiceNumber == 3 && secondDiceNumber == 3) {
        result = int.parse(score) + 10;
        score = result.toString();
        return;
      }
    });
  }

  void resetGame() {
    setState(() {
      score = "0";
      totalTurns = "10";
      firstDiceNumber = 1;
      secondDiceNumber = 1;
      result = 0;
      turnsLeft = 0;
      finalScore = 0;
      isWin = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.redAccent,
        title: Text(
          "Dice Roll",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              margin: EdgeInsets.only(top: 40),
              padding: EdgeInsets.all(20),
              width: double.infinity,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  SizedBox(height: 30),
                  Text(
                    "Score: $score",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 20),
                  Text(
                    "Turn's Left: $totalTurns",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: Container(
              padding: EdgeInsets.all(20),
              child: isWin || totalTurns == "0"
                  ? Center(
                      child: Text(
                        isWin ? "🎉 You Won!" : "😢 You Lose!",
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: isWin ? Colors.green : Colors.red,
                        ),
                      ),
                    )
                  : Row(
                      spacing: 30,
                      children: [
                        SizedBox(
                          width: 160,
                          height: 160,
                          child: Image.asset(
                            "./assets/dice/dice$firstDiceNumber.png",
                          ),
                        ),
                        SizedBox(
                          width: 160,
                          height: 160,
                          child: Image.asset(
                            "./assets/dice/dice$secondDiceNumber.png",
                          ),
                        ),
                      ],
                    ),
            ),
          ),
          Expanded(
            child: Container(
              padding: EdgeInsets.all(20),
              width: double.infinity,
              child: Column(
                spacing: 20,
                children: [
                  isWin || totalTurns == "0"
                      ? SizedBox(height: 20,)
                      : InkWell(
                          onTap: () {
                            rollTheDice();
                          },
                          child: Container(
                            height: 50,
                            width: 100,
                            decoration: BoxDecoration(
                              color: Colors.red,
                              borderRadius: BorderRadius.circular(30),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              "Roll",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                          ),
                        ),
                  SizedBox(height: 20),
                  InkWell(
                    onTap: () {
                      resetGame();
                    },
                    child: Container(
                      height: 50,
                      width: 100,
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(30),
                      ),

                      alignment: Alignment.center,
                      child: Text(
                        "Reset",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

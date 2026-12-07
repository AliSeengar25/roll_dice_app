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
    return MaterialApp(home: MyHomePage(), debugShowCheckedModeBanner: false);
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int score = 0;
  int turnsLeft = 10;
  String? firstImage;
  String? secondImage;
  String message = "Click Roll to start!";

  void roleDice() {
    if (score >= 30) {
      setState(() {
        firstImage = null;
        secondImage = null;
      });
      message = "You won, Click Reset to continue";
      return;
    }
    if (turnsLeft == 0) {
      message = "You have lost, Click Reset to try again";
      setState(() {
        firstImage = null;
        secondImage = null;
      });
      return;
    }
    int firstNum = getRandomNum();
    int secondNum = getRandomNum();

    setState(() {
      if ((firstNum == 1 && secondNum == 1) ||
          (firstNum == 6 && secondNum == 6)) {
        score += 10;
      }
      turnsLeft -= 1;
      firstImage = "assets/images/dice$firstNum.png";
      secondImage = "assets/images/dice$secondNum.png";
    });
  }

  void reset() {
    setState(() {
      score = 0;
      turnsLeft = 10;
      message = "Click Roll to start!";
      firstImage = null;
      secondImage = null;
    });
  }

  int getRandomNum() {
    return Random().nextInt(5) + 1;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
        title: Center(
          child: const Text(
            "Dice Game",
            style: TextStyle(color: Colors.white, fontSize: 30),
          ),
        ),
      ),
      body: Container(
        padding: EdgeInsets.all(30),
        width: double.infinity,
        child: Column(
          spacing: 50,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            // score
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    "Score: $score",
                    style: TextStyle(fontSize: 30, color: Colors.black),
                  ),
                  Text(
                    "Turns Left: $turnsLeft",
                    style: TextStyle(fontSize: 30, color: Colors.black),
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 2,
              child: firstImage != null
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 20,
                      children: [
                        Expanded(child: Image.asset(firstImage!)),
                        Expanded(child: Image.asset(secondImage!)),
                      ],
                    )
                  : Center(
                      child: Text(message, style: TextStyle(fontSize: 40)),
                    ),
            ),
            Expanded(
              child: Center(
                child: Column(
                  spacing: 30,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        roleDice();
                      },
                      style: ButtonStyle(
                        backgroundColor: WidgetStatePropertyAll(Colors.red),
                        minimumSize: WidgetStateProperty.all(Size(150, 50)),
                      ),
                      child: Text(
                        "Roll",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        reset();
                      },
                      style: ButtonStyle(
                        backgroundColor: WidgetStatePropertyAll(Colors.red),
                        minimumSize: WidgetStateProperty.all(Size(150, 50)),
                      ),
                      child: Text(
                        "Reset",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:confetti/confetti.dart';
import 'dart:math';

void main() {
  runApp(const NumberGuessingApp());
}

class NumberGuessingApp extends StatelessWidget {
  const NumberGuessingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Number Guessing Game',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      ),
      home: const GuessGamePage(),
    );
  }
}

class GuessGamePage extends StatefulWidget {
  const GuessGamePage({super.key});

  @override
  State<GuessGamePage> createState() => _GuessGamePageState();
}

class _GuessGamePageState extends State<GuessGamePage> {
  final TextEditingController _controller = TextEditingController();
  final Random _random = Random();
  late ConfettiController _confettiController;

  late int _targetNumber;
  String _feedback = "Guess a number between 1 and 100!";
  Color _feedbackColor = Colors.white;
  int _attempts = 0;

  @override
  void initState() {
    super.initState();
    _confettiController =
        ConfettiController(duration: const Duration(seconds: 2));
    _resetGame();
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  void _resetGame() {
    _targetNumber = _random.nextInt(100) + 1;
    _attempts = 0;
    _feedback = "Guess a number between 1 and 100!";
    _feedbackColor = Colors.white;
    _controller.clear();
    setState(() {});
  }

  void _checkGuess() {
    final guessText = _controller.text.trim();
    if (guessText.isEmpty) return;

    final guess = int.tryParse(guessText);
    if (guess == null || guess < 1 || guess > 100) {
      setState(() {
        _feedback = "Please enter a valid number between 1 and 100.";
        _feedbackColor = Colors.amberAccent;
      });
      return;
    }

    setState(() {
      _attempts++;
      if (guess < _targetNumber) {
        _feedback = "⬇️ Too low! Try again.";
        _feedbackColor = Colors.orangeAccent;
      } else if (guess > _targetNumber) {
        _feedback = "⬆️ Too high! Try again.";
        _feedbackColor = Colors.redAccent;
      } else {
        _feedback = "🎉 Correct! You guessed it in $_attempts tries.";
        _feedbackColor = Colors.greenAccent;
        _confettiController.play();
      }
    });

    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          '🎯 Number Guessing Game 🎯',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.tealAccent,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.black,
      ),
      body: Stack(
        alignment: Alignment.topCenter,
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  AnimatedDefaultTextStyle(
                    duration: const Duration(milliseconds: 300),
                    style: TextStyle(
                      color: _feedbackColor,
                      fontSize: 22,
                      fontWeight: FontWeight.w500,
                    ),
                    child: Text(
                      _feedback,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 10),
                  // 🧮 Attempt Counter
                  Text(
                    "Attempts: $_attempts",
                    style: const TextStyle(
                      fontSize: 18,
                      color: Colors.tealAccent,
                      fontWeight: FontWeight.bold,
                      shadows: [
                        Shadow(
                          blurRadius: 10,
                          color: Colors.teal,
                          offset: Offset(0, 0),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 25),
                  TextField(
                    controller: _controller,
                    keyboardType: TextInputType.number,
                    textAlign: TextAlign.center,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.grey[900],
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      labelText: 'Enter your guess',
                      labelStyle: const TextStyle(color: Colors.tealAccent),
                    ),
                    style: const TextStyle(fontSize: 18),
                  ),
                  const SizedBox(height: 25),
                  ElevatedButton(
                    onPressed: _checkGuess,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 30, vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text(
                      'Submit Guess',
                      style: TextStyle(fontSize: 18),
                    ),
                  ),
                  const SizedBox(height: 10),
                  OutlinedButton(
                    onPressed: _resetGame,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.tealAccent,
                      side: const BorderSide(color: Colors.tealAccent),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 25, vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text(
                      'Restart Game',
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ],
              ),
            ),
          ),
          ConfettiWidget(
            confettiController: _confettiController,
            blastDirectionality: BlastDirectionality.explosive,
            emissionFrequency: 0.05,
            numberOfParticles: 20,
            gravity: 0.3,
            colors: const [
              Colors.tealAccent,
              Colors.greenAccent,
              Colors.pinkAccent,
              Colors.yellowAccent,
            ],
          ),
        ],
      ),
    );
  }
}

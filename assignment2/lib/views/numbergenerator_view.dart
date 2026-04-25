import 'package:assignment2/models/numbergenerator_model.dart';
import 'package:flutter/material.dart';
 
class NumberGeneratorView extends StatefulWidget {
  const NumberGeneratorView({super.key});
 
  @override
  State<NumberGeneratorView> createState() => _NumberGeneratorViewState();
}
 
class _NumberGeneratorViewState extends State<NumberGeneratorView> {
  final NumberGeneratorModel _model = NumberGeneratorModel();
  late ({int num1, int num2}) numbers;
  int incorrectScore = 0;
  int correctScore = 0;
  String resultMessage = 'Pick the larger number';
 
  bool get _isGameOver => correctScore >= 10 || incorrectScore >= 10;
 
  @override
  void initState() {
    super.initState();
    numbers = _model.generateNumber();
  }
 
  void _handleAnswer(int selectedNumber) {
    if (_isGameOver) return;
 
    final isCorrect = _model.checkAnswer(
      selectedNumber: selectedNumber,
      num1: numbers.num1,
      num2: numbers.num2,
    );
 
    setState(() {
      if (isCorrect) {
        correctScore++;
        resultMessage = correctScore >= 10 ? 'You win!' : 'Correct!';
      } else {
        incorrectScore++;
        resultMessage = incorrectScore >= 10 ? 'You lose!' : 'Wrong!';
      }
 
      if (!_isGameOver) {
        numbers = _model.generateNumber();
      }
    });
  }
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Center(child: Text('Number Generator')),
        backgroundColor: Colors.blueGrey,
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                SizedBox(
                  width: 180,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: _isGameOver
                        ? null
                        : () => _handleAnswer(numbers.num1),
                    child: Text(
                      '${numbers.num1}',
                      style: const TextStyle(fontSize: 30),
                    ),
                  ),
                ),
                SizedBox(
                  width: 180,
                  height: 50,
 
                  child: ElevatedButton(
                    onPressed: _isGameOver
                        ? null
                        : () => _handleAnswer(numbers.num2),
                    child: Text(
                      '${numbers.num2}',
                      style: const TextStyle(fontSize: 30),
                    ),
                  ),
                ),
              ],
            ),
            Text(
              resultMessage,
              style: TextStyle(
                fontSize: 34,
                fontWeight: FontWeight.bold,
                color: resultMessage == 'Correct!' || resultMessage == 'You win!'
                    ? Colors.blue
                    : resultMessage == 'Wrong!' || resultMessage == 'You lose!'
                    ? Colors.red
                    : Colors.black,
              ),
              textAlign: TextAlign.center,
            ),
            RichText(
              text: TextSpan(
                text: 'Incorrect: ',
                style: const TextStyle(color: Colors.black, fontSize: 30),
                children: <TextSpan>[
                  TextSpan(
                    text: '$incorrectScore',
                    style: const TextStyle(color: Colors.red),
                  ),
                ],
              ),
            ),
            RichText(
              text: TextSpan(
                text: 'Correct: ',
                style: const TextStyle(color: Colors.black, fontSize: 30),
                children: <TextSpan>[
                  TextSpan(
                    text: '$correctScore',
                    style: const TextStyle(color: Colors.blue),
                  ),
                ],
              ),
            ),
            SizedBox(
              width: double.infinity,
              height: 80,
              child: ElevatedButton(
                onPressed: () {
                  setState(() {
                    incorrectScore = 0;
                    correctScore = 0;
                    resultMessage = 'Pick the larger number';
                    numbers = _model.generateNumber();
                  });
                },
                child: const Text('Restart', style: TextStyle(fontSize: 40)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
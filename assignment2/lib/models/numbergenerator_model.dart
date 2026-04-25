import 'dart:math';
 
class NumberGeneratorModel {
  final Random _random = Random();
 
  ({int num1, int num2}) generateNumber() {
    final num1 = _random.nextInt(100);
    int num2;
 
    do {
      num2 = _random.nextInt(100);
    } while (num1 == num2);
 
    return (num1: num1, num2: num2);
  }
 
  bool checkAnswer({
    required int selectedNumber,
    required int num1,
    required int num2,
  }) {
    final largerNumber = num1 > num2 ? num1 : num2;
    return selectedNumber == largerNumber;
  }
}
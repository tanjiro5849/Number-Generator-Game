
import 'dart:math';

class NumberGameModel {
  int leftNumber = 0;
  int rightNumber = 0;

  int correct = 0;
  int incorrect = 0;

  bool gameOver = false;
  String message = '';

  final Random random = Random();

  NumberGameModel() {
    generateNumbers();
  }

  void generateNumbers() {
    leftNumber = random.nextInt(100) + 1;
    rightNumber = random.nextInt(100) + 1;

    while (leftNumber == rightNumber) {
      rightNumber = random.nextInt(100) + 1;
    }
  }

  void checkAnswer(bool selectedLeft) {
    if (gameOver) return;

    bool isCorrect;

    if (selectedLeft) {
      isCorrect = leftNumber > rightNumber;
    } else {
      isCorrect = rightNumber > leftNumber;
    }

    if (isCorrect) {
      correct++;
    } else {
      incorrect++;
    }

    if (correct + incorrect >= 10) {
      gameOver = true;
      message = 'Round Complete!';
    } else {
      generateNumbers();
    }
  }

  void resetGame() {
    correct = 0;
    incorrect = 0;
    gameOver = false;
    message = '';

    generateNumbers();
  }
}

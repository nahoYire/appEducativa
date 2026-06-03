import 'dart:math';
import '../models/question_model.dart';

enum MathTopic { addition, subtraction, multiplication, division }

class MathLogicService {
  final Random _random = Random();

  Question generateQuestion(MathTopic topic, int difficulty) {
    int num1, num2, answer;
    String operator;

    switch (topic) {
      case MathTopic.addition:
        num1 = _random.nextInt(10 * difficulty) + 1;
        num2 = _random.nextInt(10 * difficulty) + 1;
        answer = num1 + num2;
        operator = '+';
        break;
      case MathTopic.subtraction:
        num1 = _random.nextInt(10 * difficulty) + 5;
        num2 = _random.nextInt(num1); // Ensure positive result
        answer = num1 - num2;
        operator = '-';
        break;
      case MathTopic.multiplication:
        num1 = _random.nextInt(5 + difficulty) + 1;
        num2 = _random.nextInt(10) + 1;
        answer = num1 * num2;
        operator = '×';
        break;
      case MathTopic.division:
        num2 = _random.nextInt(5 + difficulty) + 1;
        answer = _random.nextInt(10) + 1;
        num1 = num2 * answer; // Ensure integer result
        operator = '÷';
        break;
    }

    List<String> options = _generateOptions(answer, difficulty);
    int correctIndex = options.indexOf(answer.toString());

    return Question(
      question: '$num1 $operator $num2 = ?',
      options: options,
      correctAnswerIndex: correctIndex,
    );
  }

  List<String> _generateOptions(int answer, int difficulty) {
    Set<int> options = {answer};
    while (options.length < 4) {
      int offset = _random.nextInt(10) + 1;
      int fakeOption = _random.nextBool() ? answer + offset : answer - offset;
      if (fakeOption >= 0) {
        options.add(fakeOption);
      }
    }
    List<String> result = options.map((e) => e.toString()).toList();
    result.shuffle();
    return result;
  }
}

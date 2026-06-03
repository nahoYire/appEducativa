import 'dart:math';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../utils/app_colors.dart';
import '../providers/user_provider.dart';
import '../widgets/elephant_guide.dart';
import '../services/tts_service.dart';
import '../services/sound_service.dart';

enum OperationType { addition, subtraction, multiplication, division }

class MathOperationsScreen extends StatefulWidget {
  final OperationType type;

  const MathOperationsScreen({super.key, required this.type});

  @override
  State<MathOperationsScreen> createState() => _MathOperationsScreenState();
}

class _MathOperationsScreenState extends State<MathOperationsScreen> {
  late int _num1;
  late int _num2;
  late int _correctAnswer;
  late List<int> _options;
  final Random _random = Random();
  final TtsService _ttsService = TtsService();
  final SoundService _soundService = SoundService();

  int _correctCount = 0;
  int _incorrectCount = 0;

  @override
  void initState() {
    super.initState();
    _generateQuestion();
  }

  void _generateQuestion() {
    switch (widget.type) {
      case OperationType.addition:
        _num1 = _random.nextInt(10) + 1;
        _num2 = _random.nextInt(10) + 1;
        _correctAnswer = _num1 + _num2;
        break;
      case OperationType.subtraction:
        _num1 = _random.nextInt(10) + 10;
        _num2 = _random.nextInt(10) + 1;
        _correctAnswer = _num1 - _num2;
        break;
      case OperationType.multiplication:
        _num1 = _random.nextInt(5) + 1;
        _num2 = _random.nextInt(5) + 1;
        _correctAnswer = _num1 * _num2;
        break;
      case OperationType.division:
        _num2 = _random.nextInt(5) + 1;
        _correctAnswer = _random.nextInt(5) + 1;
        _num1 = _num2 * _correctAnswer;
        break;
    }

    _options = [_correctAnswer];
    while (_options.length < 4) {
      int wrong = _correctAnswer + _random.nextInt(10) - 5;
      if (wrong >= 0 && !_options.contains(wrong)) {
        _options.add(wrong);
      }
    }
    _options.shuffle();
    setState(() {});
    _ttsService.speak(context, _getQuestionText());
  }

  String _getQuestionText() {
    String symbol = "";
    switch (widget.type) {
      case OperationType.addition: symbol = "más"; break;
      case OperationType.subtraction: symbol = "menos"; break;
      case OperationType.multiplication: symbol = "por"; break;
      case OperationType.division: symbol = "entre"; break;
    }
    return "¿Cuánto es $_num1 $symbol $_num2?";
  }

  String _getSymbol() {
    switch (widget.type) {
      case OperationType.addition: return "+";
      case OperationType.subtraction: return "-";
      case OperationType.multiplication: return "×";
      case OperationType.division: return "÷";
    }
  }

  void _checkAnswer(int selected) {
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    
    if (selected == _correctAnswer) {
      setState(() { _correctCount++; });
      userProvider.addStats(1, 1);
      userProvider.addStars(5);
      _soundService.playCorrect(context);
      _ttsService.speak(context, "¡Excelente! ¡Muy bien!");
      _showFeedback(true);
    } else {
      setState(() { _incorrectCount++; });
      userProvider.addStats(1, 0);
      _soundService.playWrong(context);
      _ttsService.speak(context, "¡Oh no! Inténtalo en el siguiente.");
      _showFeedback(false);
    }
  }

  void _showFeedback(bool isCorrect) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(isCorrect ? '🎉 ¡CORRECTO! 🎉' : '❌ INCORRECTO ❌', 
              style: TextStyle(color: isCorrect ? Colors.green : Colors.red, fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            Text(isCorrect ? '🌟 +5 estrellas 🌟' : '¡Sigue practicando!', style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 20),
            Text(isCorrect ? '🐘' : '🐘💨', style: const TextStyle(fontSize: 60)).animate().scale(),
          ],
        ),
      ),
    );

    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pop(context);
      _generateQuestion();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_getSymbol() == "+" ? "SUMAS" : "MATEMÁTICAS"),
        backgroundColor: AppColors.orange,
        actions: [
          _scoreBoard(),
        ],
      ),
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(gradient: AppColors.mainGradient),
        child: Column(
          children: [
            const SizedBox(height: 20),
            ElephantGuide(message: _getQuestionText(), autoSpeak: false),
            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _numberCircle('$_num1'),
                Text(_getSymbol(), style: const TextStyle(fontSize: 50, fontWeight: FontWeight.bold, color: Colors.white)),
                _numberCircle('$_num2'),
                const Text('=', style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold, color: Colors.white)),
                _numberCircle('?', isQuestion: true),
              ],
            ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.all(20),
              child: GridView.count(
                shrinkWrap: true,
                crossAxisCount: 2,
                childAspectRatio: 2,
                mainAxisSpacing: 15,
                crossAxisSpacing: 15,
                children: _options.map((opt) => _optionButton(opt)).toList(),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _scoreBoard() {
    return Padding(
      padding: const EdgeInsets.only(right: 15),
      child: Row(
        children: [
          _scoreChip('✅', _correctCount, Colors.green),
          const SizedBox(width: 10),
          _scoreChip('❌', _incorrectCount, Colors.red),
        ],
      ),
    );
  }

  Widget _scoreChip(String icon, int count, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
      child: Row(
        children: [
          Text(icon, style: const TextStyle(fontSize: 14)),
          const SizedBox(width: 4),
          Text('$count', style: TextStyle(color: color, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _numberCircle(String text, {bool isQuestion = false}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10),
      height: 80,
      width: 80,
      decoration: BoxDecoration(
        color: isQuestion ? Colors.white : AppColors.yellow,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 4),
        boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 5)],
      ),
      child: Center(
        child: Text(
          text,
          style: TextStyle(
            fontSize: 40,
            fontWeight: FontWeight.bold,
            color: isQuestion ? Colors.blue : Colors.black87,
          ),
        ),
      ),
    ).animate(key: ValueKey(text)).scale();
  }

  Widget _optionButton(int val) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        elevation: 5,
      ),
      onPressed: () => _checkAnswer(val),
      child: Text(
        '$val',
        style: const TextStyle(fontSize: 35, fontWeight: FontWeight.bold, color: Colors.blueAccent),
      ),
    );
  }
}

import 'dart:math';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../utils/app_colors.dart';
import '../providers/user_provider.dart';
import '../widgets/elephant_guide.dart';
import '../services/tts_service.dart';
import '../services/sound_service.dart';

class SequenceGameScreen extends StatefulWidget {
  const SequenceGameScreen({super.key});

  @override
  State<SequenceGameScreen> createState() => _SequenceGameScreenState();
}

class _SequenceGameScreenState extends State<SequenceGameScreen> {
  late List<int> _sequence;
  late int _missingIndex;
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
    _generateSequence();
  }

  void _generateSequence() {
    int start = _random.nextInt(10);
    int step = _random.nextInt(3) + 1;
    _sequence = List.generate(4, (index) => start + (index * step));
    _missingIndex = _random.nextInt(4);
    _correctAnswer = _sequence[_missingIndex];
    
    _options = [_correctAnswer];
    while (_options.length < 4) {
      int wrong = _random.nextInt(30);
      if (!_sequence.contains(wrong) && !_options.contains(wrong)) {
        _options.add(wrong);
      }
    }
    _options.shuffle();
    setState(() {});
    _ttsService.speak(context, "¿Qué número falta en la serie?");
  }

  void _check(int val) {
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    
    if (val == _correctAnswer) {
      setState(() { _correctCount++; });
      userProvider.addStats(1, 1);
      userProvider.addStars(10);
      _soundService.playCorrect(context);
      _ttsService.speak(context, "¡Genial! El número es $_correctAnswer");
      _showFeedback(true);
    } else {
      setState(() { _incorrectCount++; });
      userProvider.addStats(1, 0);
      _soundService.playWrong(context);
      _ttsService.speak(context, "¡Incorrecto! Prueba otra vez en la siguiente.");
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
            Text(isCorrect ? '🔢 ¡MAESTRO! 🔢' : '❌ ¡UPS! ❌', 
              style: TextStyle(color: isCorrect ? Colors.blue : Colors.red, fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            Text(isCorrect ? '🐘' : '🐘💧', style: const TextStyle(fontSize: 60)).animate().scale(),
          ],
        ),
      ),
    );

    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pop(context);
      _generateSequence();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("SECUENCIAS"), 
        backgroundColor: AppColors.green,
        actions: [_scoreBoard()],
      ),
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(gradient: AppColors.mainGradient),
        child: Column(
          children: [
            const SizedBox(height: 20),
            const ElephantGuide(message: "¿Qué número falta?", autoSpeak: false),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(4, (index) {
                return _sequenceItem(index == _missingIndex ? "?" : "${_sequence[index]}", index == _missingIndex);
              }),
            ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Wrap(
                spacing: 15,
                runSpacing: 15,
                children: _options.map((opt) => _optionButton(opt)).toList(),
              ),
            ),
            const Spacer(),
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

  Widget _sequenceItem(String text, bool isMissing) {
    return Container(
      margin: const EdgeInsets.all(5),
      height: 70,
      width: 70,
      decoration: BoxDecoration(
        color: isMissing ? Colors.white : AppColors.yellow,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.white, width: 3),
      ),
      child: Center(
        child: Text(text, style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: isMissing ? Colors.blue : Colors.black)),
      ),
    ).animate(key: ValueKey(text + _correctAnswer.toString())).scale();
  }

  Widget _optionButton(int val) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      onPressed: () => _check(val),
      child: Text("$val", style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold, color: AppColors.deepBlue)),
    );
  }
}

import 'dart:math';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../utils/app_colors.dart';
import '../providers/user_provider.dart';
import '../widgets/elephant_guide.dart';
import '../services/tts_service.dart';
import '../services/sound_service.dart';

class NumbersQuizScreen extends StatefulWidget {
  const NumbersQuizScreen({super.key});

  @override
  State<NumbersQuizScreen> createState() => _NumbersQuizScreenState();
}

class _NumbersQuizScreenState extends State<NumbersQuizScreen> {
  late int _targetNumber;
  late List<int> _options;
  final Random _random = Random();
  final TtsService _ttsService = TtsService();
  final SoundService _soundService = SoundService();

  int _correctCount = 0;
  int _incorrectCount = 0;

  @override
  void initState() {
    super.initState();
    _nextLevel();
  }

  void _nextLevel() {
    _targetNumber = _random.nextInt(20) + 1;
    _options = [_targetNumber];
    while (_options.length < 4) {
      int wrong = _random.nextInt(20) + 1;
      if (!_options.contains(wrong)) _options.add(wrong);
    }
    _options.shuffle();
    setState(() {});
    _ttsService.speak(context, "¿Dónde está el número $_targetNumber?");
  }

  void _check(int val) {
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    if (val == _targetNumber) {
      setState(() { _correctCount++; });
      userProvider.addStats(1, 1);
      userProvider.addStars(5);
      _soundService.playCorrect(context);
      _ttsService.speak(context, "¡Correcto! Es el $_targetNumber");
      _showFeedback(true);
    } else {
      setState(() { _incorrectCount++; });
      userProvider.addStats(1, 0);
      _soundService.playWrong(context);
      _ttsService.speak(context, "¡No! Inténtalo de nuevo.");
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
            Text(isCorrect ? '🌟 ¡BIEN! 🌟' : '❌ ¡UPS! ❌', 
              style: TextStyle(color: isCorrect ? Colors.orange : Colors.red, fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            Text(isCorrect ? '🐘' : '🐘💦', style: const TextStyle(fontSize: 60)).animate().scale(),
          ],
        ),
      ),
    );

    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pop(context);
      _nextLevel();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("JUEGO DE NÚMEROS"),
        backgroundColor: AppColors.lightBlue,
        actions: [_scoreBoard()],
      ),
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(gradient: AppColors.mainGradient),
        child: Column(
          children: [
            const SizedBox(height: 20),
            ElephantGuide(message: "¿Dónde está el número $_targetNumber?", autoSpeak: false),
            const Spacer(),
            Wrap(
              spacing: 20,
              runSpacing: 20,
              alignment: WrapAlignment.center,
              children: _options.map((opt) => _numberButton(opt)).toList(),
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

  Widget _numberButton(int val) {
    return GestureDetector(
      onTap: () => _check(val),
      child: Container(
        height: 100, width: 100,
        decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, border: Border.all(color: AppColors.yellow, width: 5), boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 5)]),
        child: Center(child: Text('$val', style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: Colors.blueAccent))),
      ),
    ).animate(key: ValueKey(val + _targetNumber)).scale();
  }
}

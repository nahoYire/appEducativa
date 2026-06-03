import 'dart:math';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../utils/app_colors.dart';
import '../providers/user_provider.dart';
import '../widgets/elephant_guide.dart';
import '../services/tts_service.dart';
import '../services/sound_service.dart';

class ShapesGameScreen extends StatefulWidget {
  const ShapesGameScreen({super.key});

  @override
  State<ShapesGameScreen> createState() => _ShapesGameScreenState();
}

class _ShapesGameScreenState extends State<ShapesGameScreen> {
  final List<Map<String, dynamic>> _shapes = [
    {'name': 'Círculo', 'icon': Icons.circle, 'color': Colors.red},
    {'name': 'Cuadrado', 'icon': Icons.square, 'color': Colors.blue},
    {'name': 'Triángulo', 'icon': Icons.change_history, 'color': Colors.green},
    {'name': 'Estrella', 'icon': Icons.star, 'color': Colors.yellow},
    {'name': 'Pentágono', 'icon': Icons.pentagon, 'color': Colors.orange},
    {'name': 'Corazón', 'icon': Icons.favorite, 'color': Colors.pink},
  ];

  late Map<String, dynamic> _targetShape;
  late List<Map<String, dynamic>> _options;
  final Random _random = Random();
  final TtsService _ttsService = TtsService();
  final SoundService _soundService = SoundService();

  int _correctCount = 0;
  int _incorrectCount = 0;

  @override
  void initState() {
    super.initState();
    _generateLevel();
  }

  void _generateLevel() {
    _targetShape = _shapes[_random.nextInt(_shapes.length)];
    List<Map<String, dynamic>> otherShapes = List.from(_shapes)..remove(_targetShape);
    otherShapes.shuffle();
    _options = [_targetShape, otherShapes[0], otherShapes[1]];
    _options.shuffle();
    setState(() {});
    _ttsService.speak(context, "¿Dónde está el ${_targetShape['name']}?");
  }

  void _checkAnswer(String name) {
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    
    if (name == _targetShape['name']) {
      setState(() { _correctCount++; });
      userProvider.addStats(1, 1);
      userProvider.addStars(5);
      _soundService.playCorrect(context);
      _ttsService.speak(context, "¡Bien hecho! Es un ${_targetShape['name']}");
      _showFeedback(true);
    } else {
      setState(() { _incorrectCount++; });
      userProvider.addStats(1, 0);
      _soundService.playWrong(context);
      _ttsService.speak(context, "¡Casi! Inténtalo de nuevo.");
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
            Text(isCorrect ? '🌟 ¡MUY BIEN! 🌟' : '❌ ¡UPS! ❌', 
              style: TextStyle(color: isCorrect ? Colors.orange : Colors.red, fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            Text(isCorrect ? '🐘' : '🐘💧', style: const TextStyle(fontSize: 60)).animate().scale(),
          ],
        ),
      ),
    );

    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pop(context);
      _generateLevel();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("JUEGO DE FORMAS"), 
        backgroundColor: AppColors.pink,
        actions: [_scoreBoard()],
      ),
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(gradient: AppColors.mainGradient),
        child: Column(
          children: [
            const SizedBox(height: 20),
            ElephantGuide(message: "¿Dónde está el ${_targetShape['name']}?", autoSpeak: false),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: _options.map((shape) => _shapeOption(shape)).toList(),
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

  Widget _shapeOption(Map<String, dynamic> shape) {
    return GestureDetector(
      onTap: () => _checkAnswer(shape['name']),
      child: Container(
        height: 120,
        width: 100,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 5)],
        ),
        child: Icon(shape['icon'], size: 70, color: shape['color']),
      ).animate(key: ValueKey(shape['name'] + _targetShape['name']))
       .scale(duration: 500.ms, curve: Curves.easeOutBack),
    );
  }
}

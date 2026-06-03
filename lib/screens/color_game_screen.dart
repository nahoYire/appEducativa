import 'dart:math';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../utils/app_colors.dart';
import '../providers/user_provider.dart';
import '../widgets/elephant_guide.dart';
import '../services/tts_service.dart';
import '../services/sound_service.dart';

class ColorGameScreen extends StatefulWidget {
  final String? initialTarget;

  const ColorGameScreen({super.key, this.initialTarget});

  @override
  State<ColorGameScreen> createState() => _ColorGameScreenState();
}

class _ColorGameScreenState extends State<ColorGameScreen> {
  final List<Map<String, dynamic>> _colorOptions = [
    {'name': 'Rojo', 'color': Colors.red, 'emoji': '🍎'},
    {'name': 'Azul', 'color': Colors.blue, 'emoji': '🦋'},
    {'name': 'Verde', 'color': Colors.green, 'emoji': '🥦'},
    {'name': 'Amarillo', 'color': Colors.yellow, 'emoji': '☀️'},
    {'name': 'Naranja', 'color': Colors.orange, 'emoji': '🍊'},
    {'name': 'Rosa', 'color': Colors.pink, 'emoji': '🌸'},
    {'name': 'Morado', 'color': Colors.purple, 'emoji': '🍇'},
    {'name': 'Blanco', 'color': Colors.white, 'emoji': '☁️'},
  ];

  late Map<String, dynamic> _target;
  late List<Map<String, dynamic>> _options;
  final Random _random = Random();
  final TtsService _ttsService = TtsService();
  final SoundService _soundService = SoundService();

  int _correctCount = 0;
  int _incorrectCount = 0;

  @override
  void initState() {
    super.initState();
    _nextLevel(isInitial: true);
  }

  void _nextLevel({bool isInitial = false}) {
    if (isInitial && widget.initialTarget != null) {
      _target = _colorOptions.firstWhere((c) => c['name'] == widget.initialTarget, orElse: () => _colorOptions[0]);
    } else {
      _target = _colorOptions[_random.nextInt(_colorOptions.length)];
    }
    
    List<Map<String, dynamic>> others = List.from(_colorOptions)..removeWhere((c) => c['name'] == _target['name']);
    others.shuffle();
    _options = [_target, others[0], others[1]];
    _options.shuffle();
    setState(() {});
    _ttsService.speak(context, "Toca el color ${_target['name']}");
  }

  void _check(String name) {
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    
    if (name == _target['name']) {
      setState(() { _correctCount++; });
      userProvider.addStats(1, 1);
      userProvider.addStars(5);
      _soundService.playCorrect(context);
      _ttsService.speak(context, "¡Si! Es el color ${_target['name']}");
      _showFeedback(true);
    } else {
      setState(() { _incorrectCount++; });
      userProvider.addStats(1, 0);
      _soundService.playWrong(context);
      _ttsService.speak(context, "¡Nop! Ese no era.");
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
            Text(isCorrect ? '🎨 ¡INCREÍBLE! 🎨' : '❌ ¡OH NO! ❌', 
              style: TextStyle(color: isCorrect ? Colors.purple : Colors.red, fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            Text(isCorrect ? '🐘' : '🐘💨', style: const TextStyle(fontSize: 60)).animate().scale(),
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
        title: const Text("JUEGO DE COLORES"), 
        backgroundColor: AppColors.purple,
        actions: [_scoreBoard()],
      ),
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(gradient: AppColors.mainGradient),
        child: Column(
          children: [
            const SizedBox(height: 20),
            ElephantGuide(message: "¿Dónde está el ${_target['name']}?", autoSpeak: false),
            const Spacer(),
            Wrap(
              spacing: 20,
              runSpacing: 20,
              alignment: WrapAlignment.center,
              children: _options.map((opt) => _colorBalloon(opt)).toList(),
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

  Widget _colorBalloon(Map<String, dynamic> opt) {
    return GestureDetector(
      onTap: () => _check(opt['name']),
      child: Column(
        children: [
          Container(
            height: 120,
            width: 120,
            decoration: BoxDecoration(
              color: opt['color'],
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 6),
              boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 10)],
            ),
            child: Center(child: Text(opt['emoji'], style: const TextStyle(fontSize: 50))),
          ).animate(key: ValueKey(opt['name'] + _target['name']))
           .moveY(begin: 10, end: -10, duration: 1.seconds, curve: Curves.easeInOut).then().moveY(begin: -10, end: 10),
          const SizedBox(height: 10),
          Text(opt['name'], style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
        ],
      ),
    );
  }
}

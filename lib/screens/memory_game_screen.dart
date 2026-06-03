import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../utils/app_colors.dart';
import '../providers/user_provider.dart';
import '../services/sound_service.dart';
import '../services/tts_service.dart';

class MemoryGameScreen extends StatefulWidget {
  const MemoryGameScreen({super.key});

  @override
  State<MemoryGameScreen> createState() => _MemoryGameScreenState();
}

class _MemoryGameScreenState extends State<MemoryGameScreen> {
  final List<String> _items = ['🍎', '🐶', '🚗', '🏠', '⭐️', '🌸', '🍎', '🐶', '🚗', '🏠', '⭐️', '🌸'];
  late List<bool> _flipped;
  late List<bool> _matched;
  int? _firstIndex;
  bool _busy = false;

  int _correctCount = 0;
  int _incorrectCount = 0;

  @override
  void initState() {
    super.initState();
    _items.shuffle();
    _flipped = List.generate(_items.length, (_) => false);
    _matched = List.generate(_items.length, (_) => false);
    TtsService().speak(context, "¡Juego de memoria! Encuentra las parejas.");
  }

  void _onTap(int index) {
    if (_busy || _flipped[index] || _matched[index]) return;

    setState(() {
      _flipped[index] = true;
    });

    if (_firstIndex == null) {
      _firstIndex = index;
    } else {
      _busy = true;
      if (_items[_firstIndex!] == _items[index]) {
        // Match
        setState(() {
          _matched[_firstIndex!] = true;
          _matched[index] = true;
          _correctCount++;
          _firstIndex = null;
          _busy = false;
        });
        SoundService().playCorrect(context);
        if (_matched.every((m) => m)) {
          Provider.of<UserProvider>(context, listen: false).addStars(20);
          _showWinDialog();
        }
      } else {
        // No match
        setState(() { _incorrectCount++; });
        SoundService().playWrong(context);
        Timer(const Duration(seconds: 1), () {
          setState(() {
            _flipped[_firstIndex!] = false;
            _flipped[index] = false;
            _firstIndex = null;
            _busy = false;
          });
        });
      }
    }
  }

  void _showWinDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text("¡GANASTE!"),
        content: const Text("Has encontrado todas las parejas. 🌟 +20 estrellas"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("SALIR"))
        ],
      ),
    ).then((_) => Navigator.pop(context));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("MEMORAMA"),
        backgroundColor: AppColors.orange,
        actions: [_scoreBoard()],
      ),
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.mainGradient),
        padding: const EdgeInsets.all(15),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, crossAxisSpacing: 10, mainAxisSpacing: 10),
          itemCount: _items.length,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () => _onTap(index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                decoration: BoxDecoration(
                  color: _flipped[index] || _matched[index] ? Colors.white : Colors.blueAccent,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 5)],
                ),
                child: Center(
                  child: Text(
                    _flipped[index] || _matched[index] ? _items[index] : '❓',
                    style: const TextStyle(fontSize: 40),
                  ),
                ),
              ),
            );
          },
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
}
